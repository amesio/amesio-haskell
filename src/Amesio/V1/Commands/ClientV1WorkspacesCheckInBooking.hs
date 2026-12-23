{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Check a booking in at the front desk.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.checkInBooking
module Amesio.V1.Commands.ClientV1WorkspacesCheckInBooking
  ( ClientV1WorkspacesCheckInBooking(..)
  , clientV1WorkspacesCheckInBookingCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Check a booking in at the front desk.
data ClientV1WorkspacesCheckInBooking = ClientV1WorkspacesCheckInBooking
  { clientV1WorkspacesCheckInBookingHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesCheckInBookingParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesCheckInBookingQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesCheckInBooking command.
clientV1WorkspacesCheckInBookingCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesCheckInBooking
clientV1WorkspacesCheckInBookingCommand headers params query = ClientV1WorkspacesCheckInBooking
  { clientV1WorkspacesCheckInBookingHeaders = headers
  , clientV1WorkspacesCheckInBookingParams  = params
  , clientV1WorkspacesCheckInBookingQuery   = query
  }

instance Command ClientV1WorkspacesCheckInBooking where
  commandPath    _ = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/check-in"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WorkspacesCheckInBookingHeaders
  commandParams    = Just . clientV1WorkspacesCheckInBookingParams
  commandQuery     = clientV1WorkspacesCheckInBookingQuery
  commandBody    _ = Nothing
