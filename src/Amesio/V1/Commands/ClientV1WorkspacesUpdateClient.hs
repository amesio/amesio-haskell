{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Change a client.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.updateClient
module Amesio.V1.Commands.ClientV1WorkspacesUpdateClient
  ( ClientV1WorkspacesUpdateClient(..)
  , clientV1WorkspacesUpdateClientCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Change a client.
data ClientV1WorkspacesUpdateClient = ClientV1WorkspacesUpdateClient
  { clientV1WorkspacesUpdateClientHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesUpdateClientParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesUpdateClientQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WorkspacesUpdateClientBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesUpdateClient command.
clientV1WorkspacesUpdateClientCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WorkspacesUpdateClient
clientV1WorkspacesUpdateClientCommand headers params query body = ClientV1WorkspacesUpdateClient
  { clientV1WorkspacesUpdateClientHeaders = headers
  , clientV1WorkspacesUpdateClientParams  = params
  , clientV1WorkspacesUpdateClientQuery   = query
  , clientV1WorkspacesUpdateClientBody    = body
  }

instance Command ClientV1WorkspacesUpdateClient where
  commandPath    _ = "/v1/workspaces/{workspaceId}/clients/{clientId}"
  commandMethod  _ = "patch"
  commandHeaders   = clientV1WorkspacesUpdateClientHeaders
  commandParams    = Just . clientV1WorkspacesUpdateClientParams
  commandQuery     = clientV1WorkspacesUpdateClientQuery
  commandBody      = clientV1WorkspacesUpdateClientBody
