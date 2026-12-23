{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List workspace clients.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceClients
module Amesio.V1.Commands.ClientV1WorkspacesListClients
  ( ClientV1WorkspacesListClients(..)
  , clientV1WorkspacesListClientsCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List workspace clients.
data ClientV1WorkspacesListClients = ClientV1WorkspacesListClients
  { clientV1WorkspacesListClientsHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesListClientsParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesListClientsQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesListClients command.
clientV1WorkspacesListClientsCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesListClients
clientV1WorkspacesListClientsCommand headers params query = ClientV1WorkspacesListClients
  { clientV1WorkspacesListClientsHeaders = headers
  , clientV1WorkspacesListClientsParams  = params
  , clientV1WorkspacesListClientsQuery   = query
  }

instance Command ClientV1WorkspacesListClients where
  commandPath    _ = "/v1/workspaces/{workspaceId}/clients"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesListClientsHeaders
  commandParams    = Just . clientV1WorkspacesListClientsParams
  commandQuery     = clientV1WorkspacesListClientsQuery
  commandBody    _ = Nothing
