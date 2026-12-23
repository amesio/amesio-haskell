{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Read one booking of a workspace by ID.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readWorkspaceBooking
module Amesio.V1.Commands.ClientV1WorkspacesReadWorkspaceBooking
  ( ClientV1WorkspacesReadWorkspaceBooking(..)
  , clientV1WorkspacesReadWorkspaceBookingCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Read one booking of a workspace by ID.
data ClientV1WorkspacesReadWorkspaceBooking = ClientV1WorkspacesReadWorkspaceBooking
  { clientV1WorkspacesReadWorkspaceBookingHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesReadWorkspaceBookingParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesReadWorkspaceBookingQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesReadWorkspaceBooking command.
clientV1WorkspacesReadWorkspaceBookingCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesReadWorkspaceBooking
clientV1WorkspacesReadWorkspaceBookingCommand headers params query = ClientV1WorkspacesReadWorkspaceBooking
  { clientV1WorkspacesReadWorkspaceBookingHeaders = headers
  , clientV1WorkspacesReadWorkspaceBookingParams  = params
  , clientV1WorkspacesReadWorkspaceBookingQuery   = query
  }

instance Command ClientV1WorkspacesReadWorkspaceBooking where
  commandPath    _ = "/v1/workspaces/{workspaceId}/bookings/{bookingId}"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesReadWorkspaceBookingHeaders
  commandParams    = Just . clientV1WorkspacesReadWorkspaceBookingParams
  commandQuery     = clientV1WorkspacesReadWorkspaceBookingQuery
  commandBody    _ = Nothing
