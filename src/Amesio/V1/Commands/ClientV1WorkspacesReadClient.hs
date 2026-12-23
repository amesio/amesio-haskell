{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Read a workspace client by ID.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceClient
module Amesio.V1.Commands.ClientV1WorkspacesReadClient
  ( ClientV1WorkspacesReadClient(..)
  , clientV1WorkspacesReadClientCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Read a workspace client by ID.
data ClientV1WorkspacesReadClient = ClientV1WorkspacesReadClient
  { clientV1WorkspacesReadClientHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesReadClientParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesReadClientQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesReadClient command.
clientV1WorkspacesReadClientCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesReadClient
clientV1WorkspacesReadClientCommand headers params query = ClientV1WorkspacesReadClient
  { clientV1WorkspacesReadClientHeaders = headers
  , clientV1WorkspacesReadClientParams  = params
  , clientV1WorkspacesReadClientQuery   = query
  }

instance Command ClientV1WorkspacesReadClient where
  commandPath    _ = "/v1/workspaces/{workspaceId}/clients/{clientId}"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesReadClientHeaders
  commandParams    = Just . clientV1WorkspacesReadClientParams
  commandQuery     = clientV1WorkspacesReadClientQuery
  commandBody    _ = Nothing
