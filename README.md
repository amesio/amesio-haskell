# Amesio

[![Hackage](https://img.shields.io/hackage/v/amesio)](https://hackage.haskell.org/package/amesio)

Official Amesio Haskell SDK.

📖 **[Documentation](https://amesio.com/business/docs/sdks/haskell)** · 📦 **[Hackage](https://hackage.haskell.org/package/amesio)**

## Install

On **Hackage**: [`amesio`](https://hackage.haskell.org/package/amesio)

Add `amesio` to your package's `build-depends`.

## Supported runtimes

GHC 8.10 or later (`base >= 4.14`).

The SDK runs on Linux and macOS: it sends requests through the `curl` executable, which must be on `PATH`, and reads `Idempotency-Key`s from `/dev/urandom`.

## Quick start

`Amesio` exports the client and one smart constructor per API operation, taking its headers, then its path parameters, query and body where it has them.

```haskell
{-# LANGUAGE OverloadedStrings #-}

import qualified Data.Map.Strict as Map
import qualified Data.Text as T
import           System.Environment (getEnv)

import           Amesio
  ( ClientOptions(..)
  , CommandResult(..)
  , clientV1WorkspacesReadWorkspaceBookingsCommand
  , defaultOptions
  , newClient
  , send
  )

main :: IO ()
main = do
  apiKey <- getEnv "AMESIO_API_KEY"

  let client = newClient defaultOptions { optApiKey = Just (T.pack apiKey) }
      command = clientV1WorkspacesReadWorkspaceBookingsCommand
        Map.empty
        (Map.fromList [("workspaceId", "<workspace-id>")])
        (Just (Map.fromList [("limit", "25")]))

  result <- send client command True

  print (crBody result)
```

`Amesio` gives the latest API version, the same as the `Amesio.V1.*` modules today. Import those modules to stay on that version when a later one ships.

## Authentication

| Option | Sent as | For |
|---|---|---|
| `optApiKey` | `X-API-Key: <key>` | Server-side code acting for your own workspace. Never ship a key to a browser or an app. |
| `optAccessToken` | `Authorization: Bearer <token>` | An app's OAuth access token, for workspaces and people who installed it. |

Give one of the two. An API key cannot book, move or cancel a booking, charge, or add a client: those take an app's access token. `optEndpoint` defaults to `https://api.amesio.com`; `optHeaders`, `optTimeout` (seconds, default 30), `optMaxRetries` (default 3) and `optRetryBaseDelay` (seconds, default 0.5) are optional.

To send one request with another credential, give `sendWith` a `RequestOptions` with `reqApiKey` or `reqAccessToken`; it otherwise works like `send`:

```haskell
import Amesio (RequestOptions(..), defaultRequestOptions, sendWith)

result <- sendWith defaultRequestOptions { reqAccessToken = Just "<user-access-token>" } client command True
```

A credential given to `sendWith` replaces the client's for that request only.

## Errors

With its last argument `True`, `send` throws an `AmesioError` on a non-2xx answer, after retrying a 429 or 5xx. With `False` it returns the failed `CommandResult`.

```haskell
import Control.Exception (try)

import Amesio (AmesioError(..), AmesioErrorType(..))

outcome <- try (send client command True)

case outcome of
  Right result -> print (crBody result)
  Left err
    | errorType err == NotFoundErr -> putStrLn "Not found"
    | otherwise -> print (errorStatusCode err, errorMessage err, errorBody err)
```

`errorType` is `ValidationErr` (400), `UnauthorizedErr` (401), `ForbiddenErr` (403), `NotFoundErr` (404), `ConflictErr` (409), `RateLimitErr` (429), `ServerErr` (5xx) or `UnknownErr`. `errorBody` is the error envelope as JSON text, with `code` and, when the API names a specific reason, `details.code`.

## Pagination

A list answers `{ "items": [...], "nextCursor": "..." }`. Send the same command again with the `cursor` query parameter set to `nextCursor`; when `nextCursor` is absent, there is no next page.

```haskell
import           Data.Aeson (Value(..))
import qualified Data.Aeson.KeyMap as KeyMap
import           Data.Text (Text)

nextCursor :: Maybe Value -> Maybe Text
nextCursor (Just (Object page))
  | Just (String cursor) <- KeyMap.lookup "nextCursor" page = Just cursor
nextCursor _ = Nothing
```

For every operation, its scope and its parameters, see the [API reference](https://amesio.com/business/docs/api).

## Telemetry

Every request this SDK sends carries an `X-User-Agent` header naming the SDK and its version, for example
`amesio-haskell/1.0.0`. Nothing else about
the machine it runs on is collected: never host names, internal IP addresses, directory paths, environment variables,
installed package lists, the language or runtime version, the operating system or the user.

Amesio uses this header only for maintaining API compatibility, debugging, and planning SDK deprecations. It keeps
only aggregate counts per software name and version, never stored with your account, API key or IP address. See the
[Privacy Policy](https://amesio.com/legal/privacy).

To turn it off, set `optTelemetryDisabled = True` in `ClientOptions` when you create the client, or set the
environment variable `AMESIO_TELEMETRY_DISABLED=1`.

```haskell
let client = newClient defaultOptions
      { optApiKey            = Just (T.pack apiKey)
      , optTelemetryDisabled = True
      }
```

## License

[Apache 2.0](https://github.com/amesio/amesio-haskell/blob/main/LICENSE)
