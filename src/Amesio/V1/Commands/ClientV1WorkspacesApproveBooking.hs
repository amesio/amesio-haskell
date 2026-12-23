{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Approve a workspace booking.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.approveBooking
module Amesio.V1.Commands.ClientV1WorkspacesApproveBooking
  ( ClientV1WorkspacesApproveBooking(..)
  , clientV1WorkspacesApproveBookingCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Approve a workspace booking.
data ClientV1WorkspacesApproveBooking = ClientV1WorkspacesApproveBooking
  { clientV1WorkspacesApproveBookingHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesApproveBookingParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesApproveBookingQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WorkspacesApproveBookingBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesApproveBooking command.
clientV1WorkspacesApproveBookingCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WorkspacesApproveBooking
clientV1WorkspacesApproveBookingCommand headers params query body = ClientV1WorkspacesApproveBooking
  { clientV1WorkspacesApproveBookingHeaders = headers
  , clientV1WorkspacesApproveBookingParams  = params
  , clientV1WorkspacesApproveBookingQuery   = query
  , clientV1WorkspacesApproveBookingBody    = body
  }

instance Command ClientV1WorkspacesApproveBooking where
  commandPath    _ = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/approve"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WorkspacesApproveBookingHeaders
  commandParams    = Just . clientV1WorkspacesApproveBookingParams
  commandQuery     = clientV1WorkspacesApproveBookingQuery
  commandBody      = clientV1WorkspacesApproveBookingBody
