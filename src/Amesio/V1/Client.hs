{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | HTTP client for communicating with the Amesio API.
module Amesio.V1.Client
  ( Client(..)
  , ClientOptions(..)
  , defaultOptions
  , newClient
  , RequestOptions(..)
  , defaultRequestOptions
  , send
  , sendWith
  ) where

import           Control.Concurrent (threadDelay)
import           Control.Exception (ErrorCall(..), throwIO)
import           Data.Aeson (Value(..), encode)
import qualified Data.Aeson.KeyMap as KeyMap
import           Data.Bits ((.&.), (.|.))
import qualified Data.ByteString as BS
import qualified Data.ByteString.Lazy as LBS
import           Data.Char (isAsciiLower, isAsciiUpper, isDigit)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import qualified Data.Text as T
import qualified Data.Text.Encoding as TE
import           Data.Word (Word8)
import           Numeric (showHex)
import           System.Environment (lookupEnv)
import           System.IO (IOMode(ReadMode), withBinaryFile)
import           Amesio.V1.Command (Command(..), CommandResult(..))
import qualified Amesio.V1.Command as Command
import           Amesio.V1.Errors

-- | Client configuration options.
data ClientOptions = ClientOptions
  { optEndpoint          :: !Text
  , optApiKey            :: !(Maybe Text)
    -- ^ A workspace API key, sent as @X-API-Key@.
  , optAccessToken       :: !(Maybe Text)
    -- ^ An app's OAuth access token, sent as @Authorization: Bearer@. Give
    -- one of 'optApiKey' and 'optAccessToken'.
  , optHeaders           :: !(Map.Map Text Text)
  , optTimeout           :: !Double
  , optMaxRetries        :: !Int
  , optRetryBaseDelay    :: !Double
  , optUserAgentProducts :: ![Text]
    -- ^ @name\/version@ products that name what is built on the SDK, sent in
    -- front of it: @["my-crm-sync\/2.1.0"]@ gives
    -- @my-crm-sync\/2.1.0 amesio-haskell\/\<version\>@. An entry that is not a
    -- valid RFC 9110 token pair or is longer than 64 characters is ignored,
    -- and only the first 8 valid entries are kept. An @X-User-Agent@ in
    -- 'optHeaders' still replaces the whole value.
  , optTelemetryDisabled :: !Bool
    -- ^ Send no @X-User-Agent@, and ignore 'optUserAgentProducts'; headers in
    -- 'optHeaders' still go out untouched. Setting the environment variable
    -- @AMESIO_TELEMETRY_DISABLED@ to @1@ or @true@ (any case) has the same
    -- effect; 'send' reads it, as 'newClient' is pure. Defaults to 'False'.
    -- The SDK never sets @User-Agent@ either way: curl sends its own, or the
    -- one given in 'optHeaders'.
  } deriving (Show, Eq)

-- | Default client options.
defaultOptions :: ClientOptions
defaultOptions = ClientOptions
  { optEndpoint          = "https://api.amesio.com"
  , optApiKey            = Nothing
  , optAccessToken       = Nothing
  , optHeaders           = Map.empty
  , optTimeout           = 30.0
  , optMaxRetries        = 3
  , optRetryBaseDelay    = 0.5
  , optUserAgentProducts = []
  , optTelemetryDisabled = False
  }

-- | HTTP client for communicating with the Amesio API.
data Client = Client
  { clientEndpoint       :: !Text
  , clientApiKey         :: !(Maybe Text)
  , clientAccessToken    :: !(Maybe Text)
  , clientDefaultHeaders :: !(Map.Map Text Text)
  , clientAgentHeaders   :: !(Map.Map Text Text)
    -- ^ The SDK's @X-User-Agent@, kept apart from
    -- 'clientDefaultHeaders' so 'send' can leave them out when
    -- @AMESIO_TELEMETRY_DISABLED@ is set.
  , clientTimeout        :: !Double
  , clientMaxRetries     :: !Int
  , clientRetryBaseDelay :: !Double
  } deriving (Show, Eq)

-- | Client version identifier.
clientVersion :: Text
clientVersion = "1.0.8"

-- | The SDK's own product, @amesio-haskell\/\<version\>@: the part of the
-- agent string every client shares.
sdkUserAgent :: Text
sdkUserAgent = "amesio-haskell/" <> clientVersion

-- | Sent as @X-User-Agent@, built once per client:
-- @[\<product\>\/\<version\> ...] amesio-haskell\/\<version\>@. An entry that
-- is not a valid product is dropped rather than failing the client, so a
-- library that passes an undefined version never breaks its users' requests;
-- at most the first 8 valid entries are kept, in the order given.
buildUserAgent :: [Text] -> Text
buildUserAgent products =
  T.intercalate " " (take maxUserAgentProducts (filter isUserAgentProduct products) <> [sdkUserAgent])

maxUserAgentProducts :: Int
maxUserAgentProducts = 8

maxUserAgentProductLength :: Int
maxUserAgentProductLength = 64

-- | Whether @AMESIO_TELEMETRY_DISABLED@ is @1@ or @true@ (any case,
-- surrounding whitespace ignored).
telemetryDisabledByEnvironment :: IO Bool
telemetryDisabledByEnvironment = do
  value <- lookupEnv "AMESIO_TELEMETRY_DISABLED"

  let flag = T.toLower . T.strip . T.pack <$> value

  return (flag == Just "1" || flag == Just "true")

-- | One @name\/version@ product: both halves non-empty RFC 9110 tokens, at most
-- 64 characters in all.
isUserAgentProduct :: Text -> Bool
isUserAgentProduct entry =
  T.length entry <= maxUserAgentProductLength && case T.splitOn "/" entry of
    [name, version] -> isToken name && isToken version
    _ -> False
  where
    isToken part = not (T.null part) && T.all isTokenChar part

-- | An RFC 9110 token character.
isTokenChar :: Char -> Bool
isTokenChar c =
  isAsciiLower c || isAsciiUpper c || isDigit c || c `elem` ("!#$%&'*+-.^_`|~" :: String)

-- | Create a new Client with the given configuration options.
newClient :: ClientOptions -> Client
newClient opts =
  let -- A caller's X-User-Agent wins over the SDK's, whatever its case: the
      -- map is case-sensitive, and curl would send both spellings.
      callerSetsAgent = any ((== "x-user-agent") . T.toLower) (Map.keys (optHeaders opts))
      agentHeaders
        | optTelemetryDisabled opts || callerSetsAgent = Map.empty
        | otherwise = Map.singleton "X-User-Agent" (buildUserAgent (optUserAgentProducts opts))
      baseHeaders = Map.union (optHeaders opts) $ Map.fromList [ ("Content-Type", "application/json") ]
      headers = case (optApiKey opts, optAccessToken opts) of
        (Just _, Just _)     -> errorWithoutStackTrace "Amesio: give optApiKey or optAccessToken, not both"
        (Just key, Nothing)  -> Map.insert "X-API-Key" key baseHeaders
        (Nothing, Just token) -> Map.insert "Authorization" ("Bearer " <> token) baseHeaders
        (Nothing, Nothing)   -> baseHeaders
  in Client
    { clientEndpoint       = optEndpoint opts
    , clientApiKey         = optApiKey opts
    , clientAccessToken    = optAccessToken opts
    , clientDefaultHeaders = headers
    , clientAgentHeaders   = agentHeaders
    , clientTimeout        = optTimeout opts
    , clientMaxRetries     = optMaxRetries opts
    , clientRetryBaseDelay = optRetryBaseDelay opts
    }

-- | A random (version 4) UUID, from the system's random source.
newIdempotencyKey :: IO Text
newIdempotencyKey = do
  bytes <- withBinaryFile "/dev/urandom" ReadMode (\handle -> BS.hGet handle 16)
  let stamp :: Int -> Word8 -> Word8
      stamp 6 byte = (byte .&. 0x0f) .|. 0x40
      stamp 8 byte = (byte .&. 0x3f) .|. 0x80
      stamp _ byte = byte
      hex2 byte = let digits = showHex byte "" in if length digits == 1 then '0' : digits else digits
      allDigits = concatMap hex2 (zipWith stamp [0 ..] (BS.unpack bytes))
      (p1, r1) = splitAt 8 allDigits
      (p2, r2) = splitAt 4 r1
      (p3, r3) = splitAt 4 r2
      (p4, p5) = splitAt 4 r3
  return (T.pack (p1 <> "-" <> p2 <> "-" <> p3 <> "-" <> p4 <> "-" <> p5))

-- | Options for one 'sendWith' call.
data RequestOptions = RequestOptions
  { reqApiKey      :: !(Maybe Text)
    -- ^ A workspace API key for this request only, sent as @X-API-Key@
    -- instead of the client's credential.
  , reqAccessToken :: !(Maybe Text)
    -- ^ An OAuth access token for this request only, sent as
    -- @Authorization: Bearer@ instead of the client's credential. Give one
    -- of 'reqApiKey' and 'reqAccessToken'.
  }

-- | No per-request credential: 'sendWith' uses the client's.
defaultRequestOptions :: RequestOptions
defaultRequestOptions = RequestOptions
  { reqApiKey      = Nothing
  , reqAccessToken = Nothing
  }

-- | Send a command to the API with automatic retries, with the client's
-- credential.
--
-- A POST or PATCH gets one @Idempotency-Key@, minted before the first attempt
-- and sent on every retry, so a retried request the server already applied is
-- not applied twice. A key the caller set on the command is kept.
--
-- @AMESIO_TELEMETRY_DISABLED@ is read here, once per call before the first
-- attempt, because 'newClient' is pure: when it is set, the SDK's
-- @X-User-Agent@ is left out of every attempt.
send :: Command cmd => Client -> cmd -> Bool -> IO CommandResult
send = sendWith defaultRequestOptions

-- | 'send', authenticated with the credential in the 'RequestOptions'
-- instead of the client's.
--
-- A 'reqApiKey' or 'reqAccessToken' is sent with this request and every retry
-- of it; the client's @X-API-Key@ and @Authorization@ headers, from its
-- credential or its 'optHeaders', are left out. Headers set on the command
-- still win, and the client itself is unchanged. Giving both throws an
-- 'ErrorCall' and sends nothing.
sendWith :: Command cmd => RequestOptions -> Client -> cmd -> Bool -> IO CommandResult
sendWith options client cmd raiseOnError = do
  credential <- case (reqApiKey options, reqAccessToken options) of
    (Just _, Just _)      -> throwIO (ErrorCall "Amesio: give reqApiKey or reqAccessToken, not both")
    (Just key, Nothing)   -> return (Just ("X-API-Key", key))
    (Nothing, Just token) -> return (Just ("Authorization", "Bearer " <> token))
    (Nothing, Nothing)    -> return Nothing

  telemetryDisabled <- telemetryDisabledByEnvironment

  let agentHeaders = if telemetryDisabled then Map.empty else clientAgentHeaders client
      clientHeaders = withCredential credential (clientDefaultHeaders client)
      baseHeaders = Map.union clientHeaders agentHeaders

  callHeaders <- headersForCall baseHeaders
  go callHeaders 0 Nothing
  where
    -- The request's credential replaces every one the client would send,
    -- however it was spelled in 'optHeaders'.
    withCredential Nothing headers = headers
    withCredential (Just (name, value)) headers =
      Map.insert name value (Map.filterWithKey (\key _ -> not (isCredentialHeader key)) headers)

    isCredentialHeader key = T.toLower key `elem` ["x-api-key", "authorization"]

    headersForCall baseHeaders
      | isUnsafe && not hasKey = do
          key <- newIdempotencyKey
          return (Map.insert "Idempotency-Key" key baseHeaders)
      | otherwise = return baseHeaders

    isUnsafe = T.toUpper (commandMethod cmd) `elem` ["POST", "PATCH"]
    hasKey = any ((== "idempotency-key") . T.toLower) (Map.keys (commandHeaders cmd))

    go callHeaders attempt _lastResult = do
      result <- Command.executeTimed (clientTimeout client) (clientEndpoint client) callHeaders cmd
      if crSuccess result
        then return result
        else do
          let status = read (T.unpack (crStatusCode result)) :: Int
          if not (isRetryable status) || attempt >= clientMaxRetries client
            then do
              if raiseOnError
                then raiseForStatus result
                else return result
            else do
              let delayUs = round (clientRetryBaseDelay client * (2 ^ attempt) * 1000000)
              threadDelay delayUs
              go callHeaders (attempt + 1) (Just result)

    isRetryable :: Int -> Bool
    isRetryable code = code == 429 || code >= 500

    raiseForStatus :: CommandResult -> IO CommandResult
    raiseForStatus result = do
      let status = read (T.unpack (crStatusCode result)) :: Int
          msg = case crBody result of
            Just (Object fields) | Just (String text) <- KeyMap.lookup "message" fields -> text
            _ -> T.pack ""
          errType = case status of
            400 -> ValidationErr
            401 -> UnauthorizedErr
            403 -> ForbiddenErr
            404 -> NotFoundErr
            409 -> ConflictErr
            429 -> RateLimitErr
            s | s >= 500 -> ServerErr
            _ -> UnknownErr
      throwAmesioError $ AmesioError errType msg status (fmap (TE.decodeUtf8 . LBS.toStrict . encode) (crBody result))
