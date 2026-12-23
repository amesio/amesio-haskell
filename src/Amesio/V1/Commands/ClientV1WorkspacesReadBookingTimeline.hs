{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Read the history of a booking.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readBookingTimeline
module Amesio.V1.Commands.ClientV1WorkspacesReadBookingTimeline
  ( ClientV1WorkspacesReadBookingTimeline(..)
  , clientV1WorkspacesReadBookingTimelineCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Read the history of a booking.
data ClientV1WorkspacesReadBookingTimeline = ClientV1WorkspacesReadBookingTimeline
  { clientV1WorkspacesReadBookingTimelineHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesReadBookingTimelineParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesReadBookingTimelineQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesReadBookingTimeline command.
clientV1WorkspacesReadBookingTimelineCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesReadBookingTimeline
clientV1WorkspacesReadBookingTimelineCommand headers params query = ClientV1WorkspacesReadBookingTimeline
  { clientV1WorkspacesReadBookingTimelineHeaders = headers
  , clientV1WorkspacesReadBookingTimelineParams  = params
  , clientV1WorkspacesReadBookingTimelineQuery   = query
  }

instance Command ClientV1WorkspacesReadBookingTimeline where
  commandPath    _ = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/timeline"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesReadBookingTimelineHeaders
  commandParams    = Just . clientV1WorkspacesReadBookingTimelineParams
  commandQuery     = clientV1WorkspacesReadBookingTimelineQuery
  commandBody    _ = Nothing
