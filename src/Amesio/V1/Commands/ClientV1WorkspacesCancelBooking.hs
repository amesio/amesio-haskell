{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Cancel a booking of the workspace.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.cancelWorkspaceBooking
module Amesio.V1.Commands.ClientV1WorkspacesCancelBooking
  ( ClientV1WorkspacesCancelBooking(..)
  , clientV1WorkspacesCancelBookingCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Cancel a booking of the workspace.
data ClientV1WorkspacesCancelBooking = ClientV1WorkspacesCancelBooking
  { clientV1WorkspacesCancelBookingHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesCancelBookingParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesCancelBookingQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesCancelBooking command.
clientV1WorkspacesCancelBookingCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesCancelBooking
clientV1WorkspacesCancelBookingCommand headers params query = ClientV1WorkspacesCancelBooking
  { clientV1WorkspacesCancelBookingHeaders = headers
  , clientV1WorkspacesCancelBookingParams  = params
  , clientV1WorkspacesCancelBookingQuery   = query
  }

instance Command ClientV1WorkspacesCancelBooking where
  commandPath    _ = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/cancel"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WorkspacesCancelBookingHeaders
  commandParams    = Just . clientV1WorkspacesCancelBookingParams
  commandQuery     = clientV1WorkspacesCancelBookingQuery
  commandBody    _ = Nothing
