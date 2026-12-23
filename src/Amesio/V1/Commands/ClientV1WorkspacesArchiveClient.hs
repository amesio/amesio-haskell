{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Archive a client.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.archiveClient
module Amesio.V1.Commands.ClientV1WorkspacesArchiveClient
  ( ClientV1WorkspacesArchiveClient(..)
  , clientV1WorkspacesArchiveClientCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Archive a client.
data ClientV1WorkspacesArchiveClient = ClientV1WorkspacesArchiveClient
  { clientV1WorkspacesArchiveClientHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesArchiveClientParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesArchiveClientQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesArchiveClient command.
clientV1WorkspacesArchiveClientCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesArchiveClient
clientV1WorkspacesArchiveClientCommand headers params query = ClientV1WorkspacesArchiveClient
  { clientV1WorkspacesArchiveClientHeaders = headers
  , clientV1WorkspacesArchiveClientParams  = params
  , clientV1WorkspacesArchiveClientQuery   = query
  }

instance Command ClientV1WorkspacesArchiveClient where
  commandPath    _ = "/v1/workspaces/{workspaceId}/clients/{clientId}"
  commandMethod  _ = "delete"
  commandHeaders   = clientV1WorkspacesArchiveClientHeaders
  commandParams    = Just . clientV1WorkspacesArchiveClientParams
  commandQuery     = clientV1WorkspacesArchiveClientQuery
  commandBody    _ = Nothing
