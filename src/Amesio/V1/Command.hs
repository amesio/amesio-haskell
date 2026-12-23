{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Base command typeclass and execution logic for API requests.
module Amesio.V1.Command
  ( Command(..)
  , CommandResult(..)
  , execute
  , executeWith
  , executeTimed
  , percentEncode
  ) where

import           Data.Aeson (Value, decode, encode)
import qualified Data.ByteString as BS
import qualified Data.ByteString.Lazy as LBS
import qualified Data.ByteString.Lazy.Char8 as LBS8
import           Data.Char (chr)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import qualified Data.Text as T
import qualified Data.Text.Encoding as TE
import           Data.Word (Word8)
import           System.Process (readProcessWithExitCode)

-- | Result of an API command execution.
data CommandResult = CommandResult
  { crSuccess    :: !Bool
  , crStatusCode :: !Text
  , crHeaders    :: !(Map.Map Text Text)
  , crBody       :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Typeclass for API commands.
class Command cmd where
  -- | The URL path template for this command.
  commandPath    :: cmd -> Text
  -- | The HTTP method for this command.
  commandMethod  :: cmd -> Text
  -- | Request headers for this command.
  commandHeaders :: cmd -> Map.Map Text Text
  -- | Path parameters for this command.
  commandParams  :: cmd -> Maybe (Map.Map Text Text)
  -- | Query string parameters for this command.
  commandQuery   :: cmd -> Maybe (Map.Map Text Text)
  -- | Request body for this command.
  commandBody    :: cmd -> Maybe Value

  commandParams _ = Nothing
  commandQuery  _ = Nothing
  commandBody   _ = Nothing

-- | Seconds a request may take when the caller names no bound.
defaultTimeout :: Double
defaultTimeout = 30.0

-- | Execute a command against the API using curl.
execute :: Command cmd => Text -> cmd -> IO CommandResult
execute endpoint = executeWith endpoint Map.empty

-- | Execute a command, merging the client's default headers (e.g. the
-- authorization header derived from the client api key) under the command's own
-- headers. Per-command headers take precedence over the client defaults.
executeWith :: Command cmd => Text -> Map.Map Text Text -> cmd -> IO CommandResult
executeWith = executeTimed defaultTimeout

-- | 'executeWith', bounded by a whole-request timeout in seconds.
--
-- curl reads the request from a config on stdin (@-K -@) rather than from its
-- command line: any local user can read another process's argv (@ps@,
-- @/proc/<pid>/cmdline@), and the headers carry the bearer token.
executeTimed :: Command cmd => Double -> Text -> Map.Map Text Text -> cmd -> IO CommandResult
executeTimed timeoutSeconds endpoint defaultHeaders cmd = do
  let compiledPath = compilePath (commandPath cmd) (commandParams cmd)
  let fullUrl = T.unpack endpoint <> T.unpack compiledPath <> queryString
  let method = T.unpack (T.toUpper (commandMethod cmd))
  -- A command header replaces the client's of the same name, in any case: the
  -- map is case-sensitive, and curl would send both spellings.
  let commandNames = map T.toLower (Map.keys (commandHeaders cmd))
  let clientHeaders = Map.filterWithKey (\name _ -> T.toLower name `notElem` commandNames) defaultHeaders
  let headers = Map.union (commandHeaders cmd) clientHeaders
  let hasContentType = any ((== "content-type") . T.toLower) (Map.keys headers)

  let headerLines = map (\(k, v) -> configLine "header" (T.unpack k <> ": " <> T.unpack v))
                      (Map.toList headers)

  -- JSON never starts with '@', so curl cannot mistake the body for a file name.
  let bodyLines = case commandBody cmd of
        Just body ->
          [ configLine "header" "Content-Type: application/json" | not hasContentType ]
          <> [configLine "data-binary" (T.unpack (TE.decodeUtf8 (LBS.toStrict (encode body))))]
        Nothing   -> []

  let config = unlines $
        [ configLine "url" fullUrl
        , configLine "request" method
        , configLine "max-time" (show timeoutSeconds)
        ]
        <> headerLines
        <> bodyLines

  (_exitCode, stdout, _stderr) <- readProcessWithExitCode "curl" ["-s", "-w", "\n%{http_code}", "-K", "-"] config

  let outputLines = lines stdout
  let (bodyLines', statusLines) = splitAt (length outputLines - 1) outputLines
  let statusStr = if null statusLines then "0" else last outputLines
  let bodyStr = unlines bodyLines'

  let statusCode = case reads statusStr of
        [(n, "")] -> n :: Int
        _         -> 0

  let respBody = decode (LBS8.pack bodyStr) :: Maybe Value

  return CommandResult
    { crSuccess    = statusCode >= 200 && statusCode < 300
    , crStatusCode = T.pack (show statusCode)
    , crHeaders    = Map.empty
    , crBody       = respBody
    }

  where
    queryString = case commandQuery cmd of
      Nothing -> ""
      Just q  -> "?" <> T.unpack (T.intercalate "&" (map (\(k, v) -> percentEncode k <> "=" <> percentEncode v) (Map.toList q)))

-- | One @name = "value"@ line of a curl config, quoted per curl's config syntax.
configLine :: String -> String -> String
configLine name value = name <> " = \"" <> concatMap escape value <> "\""
  where
    escape '\\' = "\\\\"
    escape '"'  = "\\\""
    escape '\n' = "\\n"
    escape '\r' = "\\r"
    escape '\t' = "\\t"
    escape c    = [c]

-- | Percent-encode a path segment or query component: every byte of the UTF-8
-- encoding outside the RFC 3986 unreserved set, so a value carrying @/@, @?@ or
-- @#@ cannot add a segment, start a query or start a fragment.
percentEncode :: Text -> Text
percentEncode = T.pack . concatMap encodeByte . BS.unpack . TE.encodeUtf8
  where
    encodeByte :: Word8 -> String
    encodeByte byte
      | isUnreserved byte = [chr (fromIntegral byte)]
      | otherwise         = ['%', hexDigit (byte `div` 16), hexDigit (byte `mod` 16)]

    isUnreserved byte =
         (byte >= 0x41 && byte <= 0x5A)
      || (byte >= 0x61 && byte <= 0x7A)
      || (byte >= 0x30 && byte <= 0x39)
      || byte `elem` [0x2D, 0x2E, 0x5F, 0x7E]

    hexDigit nibble = "0123456789ABCDEF" !! fromIntegral nibble

-- | Replace path parameter placeholders with percent-encoded values.
compilePath :: Text -> Maybe (Map.Map Text Text) -> Text
compilePath path Nothing = path
compilePath path (Just params) =
  T.concat $ go (T.splitOn "{" path)
  where
    go [] = []
    go (x:xs) = x : concatMap replacePart xs
    replacePart part =
      case T.breakOn "}" part of
        (key, rest)
          | T.null rest -> ["{", part]
          | otherwise   ->
              let value = maybe ("{" <> key <> "}") percentEncode (Map.lookup key params)
              in [value, T.drop 1 rest]
