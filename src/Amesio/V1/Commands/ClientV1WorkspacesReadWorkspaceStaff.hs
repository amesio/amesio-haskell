{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List the members of a workspace.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceStaff
module Amesio.V1.Commands.ClientV1WorkspacesReadWorkspaceStaff
  ( ClientV1WorkspacesReadWorkspaceStaff(..)
  , clientV1WorkspacesReadWorkspaceStaffCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List the members of a workspace.
data ClientV1WorkspacesReadWorkspaceStaff = ClientV1WorkspacesReadWorkspaceStaff
  { clientV1WorkspacesReadWorkspaceStaffHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesReadWorkspaceStaffParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesReadWorkspaceStaffQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesReadWorkspaceStaff command.
clientV1WorkspacesReadWorkspaceStaffCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesReadWorkspaceStaff
clientV1WorkspacesReadWorkspaceStaffCommand headers params query = ClientV1WorkspacesReadWorkspaceStaff
  { clientV1WorkspacesReadWorkspaceStaffHeaders = headers
  , clientV1WorkspacesReadWorkspaceStaffParams  = params
  , clientV1WorkspacesReadWorkspaceStaffQuery   = query
  }

instance Command ClientV1WorkspacesReadWorkspaceStaff where
  commandPath    _ = "/v1/workspaces/{workspaceId}/staff"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesReadWorkspaceStaffHeaders
  commandParams    = Just . clientV1WorkspacesReadWorkspaceStaffParams
  commandQuery     = clientV1WorkspacesReadWorkspaceStaffQuery
  commandBody    _ = Nothing
