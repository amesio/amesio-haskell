{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE DeriveGeneric #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Typed error types for the Amesio API.
module Amesio.V1.Errors
  ( AmesioError(..)
  , AmesioErrorType(..)
  , throwAmesioError
  ) where

import           Control.Exception (Exception, throwIO)
import           Data.Text (Text)
import           GHC.Generics (Generic)

-- | The type of API error.
data AmesioErrorType
  = ValidationErr       -- ^ Request input is invalid (400)
  | UnauthorizedErr     -- ^ Authentication fails (401)
  | ForbiddenErr        -- ^ User lacks permission (403)
  | NotFoundErr         -- ^ Resource is not found (404)
  | ConflictErr         -- ^ Resource conflict (409)
  | RateLimitErr        -- ^ Rate limit exceeded (429)
  | ServerErr           -- ^ Server error (5xx)
  | UnknownErr          -- ^ Unknown error
  deriving (Show, Eq, Generic)

-- | Base error for all Amesio API errors.
data AmesioError = AmesioError
  { errorType       :: !AmesioErrorType
  , errorMessage    :: !Text
  , errorStatusCode :: !Int
  , errorBody       :: !(Maybe Text)
  } deriving (Show, Eq, Generic)

instance Exception AmesioError

-- | Throw an AmesioError in IO.
throwAmesioError :: AmesioError -> IO a
throwAmesioError = throwIO
