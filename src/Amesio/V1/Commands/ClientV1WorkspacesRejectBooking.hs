{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Reject a workspace booking.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.rejectBooking
module Amesio.V1.Commands.ClientV1WorkspacesRejectBooking
  ( ClientV1WorkspacesRejectBooking(..)
  , clientV1WorkspacesRejectBookingCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Reject a workspace booking.
data ClientV1WorkspacesRejectBooking = ClientV1WorkspacesRejectBooking
  { clientV1WorkspacesRejectBookingHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesRejectBookingParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesRejectBookingQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WorkspacesRejectBookingBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesRejectBooking command.
clientV1WorkspacesRejectBookingCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WorkspacesRejectBooking
clientV1WorkspacesRejectBookingCommand headers params query body = ClientV1WorkspacesRejectBooking
  { clientV1WorkspacesRejectBookingHeaders = headers
  , clientV1WorkspacesRejectBookingParams  = params
  , clientV1WorkspacesRejectBookingQuery   = query
  , clientV1WorkspacesRejectBookingBody    = body
  }

instance Command ClientV1WorkspacesRejectBooking where
  commandPath    _ = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/reject"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WorkspacesRejectBookingHeaders
  commandParams    = Just . clientV1WorkspacesRejectBookingParams
  commandQuery     = clientV1WorkspacesRejectBookingQuery
  commandBody      = clientV1WorkspacesRejectBookingBody
