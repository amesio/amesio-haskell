{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Read a single workspace.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.getWorkspace
module Amesio.V1.Commands.ClientV1WorkspacesReadOne
  ( ClientV1WorkspacesReadOne(..)
  , clientV1WorkspacesReadOneCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Read a single workspace.
data ClientV1WorkspacesReadOne = ClientV1WorkspacesReadOne
  { clientV1WorkspacesReadOneHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesReadOneParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesReadOneQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesReadOne command.
clientV1WorkspacesReadOneCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesReadOne
clientV1WorkspacesReadOneCommand headers params query = ClientV1WorkspacesReadOne
  { clientV1WorkspacesReadOneHeaders = headers
  , clientV1WorkspacesReadOneParams  = params
  , clientV1WorkspacesReadOneQuery   = query
  }

instance Command ClientV1WorkspacesReadOne where
  commandPath    _ = "/v1/workspaces/{workspaceId}"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesReadOneHeaders
  commandParams    = Just . clientV1WorkspacesReadOneParams
  commandQuery     = clientV1WorkspacesReadOneQuery
  commandBody    _ = Nothing
