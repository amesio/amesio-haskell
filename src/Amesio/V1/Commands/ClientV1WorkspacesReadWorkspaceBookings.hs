{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List bookings for a workspace (paginated).
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceBookings
module Amesio.V1.Commands.ClientV1WorkspacesReadWorkspaceBookings
  ( ClientV1WorkspacesReadWorkspaceBookings(..)
  , clientV1WorkspacesReadWorkspaceBookingsCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List bookings for a workspace (paginated).
data ClientV1WorkspacesReadWorkspaceBookings = ClientV1WorkspacesReadWorkspaceBookings
  { clientV1WorkspacesReadWorkspaceBookingsHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesReadWorkspaceBookingsParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesReadWorkspaceBookingsQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesReadWorkspaceBookings command.
clientV1WorkspacesReadWorkspaceBookingsCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesReadWorkspaceBookings
clientV1WorkspacesReadWorkspaceBookingsCommand headers params query = ClientV1WorkspacesReadWorkspaceBookings
  { clientV1WorkspacesReadWorkspaceBookingsHeaders = headers
  , clientV1WorkspacesReadWorkspaceBookingsParams  = params
  , clientV1WorkspacesReadWorkspaceBookingsQuery   = query
  }

instance Command ClientV1WorkspacesReadWorkspaceBookings where
  commandPath    _ = "/v1/workspaces/{workspaceId}/bookings"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesReadWorkspaceBookingsHeaders
  commandParams    = Just . clientV1WorkspacesReadWorkspaceBookingsParams
  commandQuery     = clientV1WorkspacesReadWorkspaceBookingsQuery
  commandBody    _ = Nothing
