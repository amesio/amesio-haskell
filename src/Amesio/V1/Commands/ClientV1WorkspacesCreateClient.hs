{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Create a workspace client.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.createWorkspaceClient
module Amesio.V1.Commands.ClientV1WorkspacesCreateClient
  ( ClientV1WorkspacesCreateClient(..)
  , clientV1WorkspacesCreateClientCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Create a workspace client.
data ClientV1WorkspacesCreateClient = ClientV1WorkspacesCreateClient
  { clientV1WorkspacesCreateClientHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesCreateClientParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesCreateClientQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WorkspacesCreateClientBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesCreateClient command.
clientV1WorkspacesCreateClientCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WorkspacesCreateClient
clientV1WorkspacesCreateClientCommand headers params query body = ClientV1WorkspacesCreateClient
  { clientV1WorkspacesCreateClientHeaders = headers
  , clientV1WorkspacesCreateClientParams  = params
  , clientV1WorkspacesCreateClientQuery   = query
  , clientV1WorkspacesCreateClientBody    = body
  }

instance Command ClientV1WorkspacesCreateClient where
  commandPath    _ = "/v1/workspaces/{workspaceId}/clients"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WorkspacesCreateClientHeaders
  commandParams    = Just . clientV1WorkspacesCreateClientParams
  commandQuery     = clientV1WorkspacesCreateClientQuery
  commandBody      = clientV1WorkspacesCreateClientBody
