{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Get the authenticated user identity.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.users.whoAmI
module Amesio.V1.Commands.ClientV1UsersWhoami
  ( ClientV1UsersWhoami(..)
  , clientV1UsersWhoamiCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Get the authenticated user identity.
data ClientV1UsersWhoami = ClientV1UsersWhoami
  { clientV1UsersWhoamiHeaders :: !(Map.Map Text Text)
  , clientV1UsersWhoamiParams  :: !(Map.Map Text Text)
  , clientV1UsersWhoamiQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1UsersWhoami command.
clientV1UsersWhoamiCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1UsersWhoami
clientV1UsersWhoamiCommand headers params query = ClientV1UsersWhoami
  { clientV1UsersWhoamiHeaders = headers
  , clientV1UsersWhoamiParams  = params
  , clientV1UsersWhoamiQuery   = query
  }

instance Command ClientV1UsersWhoami where
  commandPath    _ = "/v1/auth/whoami"
  commandMethod  _ = "get"
  commandHeaders   = clientV1UsersWhoamiHeaders
  commandParams    = Just . clientV1UsersWhoamiParams
  commandQuery     = clientV1UsersWhoamiQuery
  commandBody    _ = Nothing
