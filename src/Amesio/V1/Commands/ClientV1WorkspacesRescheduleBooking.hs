{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Move a booking to a new range.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.rescheduleBooking
module Amesio.V1.Commands.ClientV1WorkspacesRescheduleBooking
  ( ClientV1WorkspacesRescheduleBooking(..)
  , clientV1WorkspacesRescheduleBookingCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Move a booking to a new range.
data ClientV1WorkspacesRescheduleBooking = ClientV1WorkspacesRescheduleBooking
  { clientV1WorkspacesRescheduleBookingHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesRescheduleBookingParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesRescheduleBookingQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WorkspacesRescheduleBookingBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesRescheduleBooking command.
clientV1WorkspacesRescheduleBookingCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WorkspacesRescheduleBooking
clientV1WorkspacesRescheduleBookingCommand headers params query body = ClientV1WorkspacesRescheduleBooking
  { clientV1WorkspacesRescheduleBookingHeaders = headers
  , clientV1WorkspacesRescheduleBookingParams  = params
  , clientV1WorkspacesRescheduleBookingQuery   = query
  , clientV1WorkspacesRescheduleBookingBody    = body
  }

instance Command ClientV1WorkspacesRescheduleBooking where
  commandPath    _ = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/reschedule"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WorkspacesRescheduleBookingHeaders
  commandParams    = Just . clientV1WorkspacesRescheduleBookingParams
  commandQuery     = clientV1WorkspacesRescheduleBookingQuery
  commandBody      = clientV1WorkspacesRescheduleBookingBody
