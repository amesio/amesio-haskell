{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Book a service for a client.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.createWorkspaceBooking
module Amesio.V1.Commands.ClientV1WorkspacesCreateBooking
  ( ClientV1WorkspacesCreateBooking(..)
  , clientV1WorkspacesCreateBookingCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Book a service for a client.
data ClientV1WorkspacesCreateBooking = ClientV1WorkspacesCreateBooking
  { clientV1WorkspacesCreateBookingHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesCreateBookingParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesCreateBookingQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WorkspacesCreateBookingBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesCreateBooking command.
clientV1WorkspacesCreateBookingCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WorkspacesCreateBooking
clientV1WorkspacesCreateBookingCommand headers params query body = ClientV1WorkspacesCreateBooking
  { clientV1WorkspacesCreateBookingHeaders = headers
  , clientV1WorkspacesCreateBookingParams  = params
  , clientV1WorkspacesCreateBookingQuery   = query
  , clientV1WorkspacesCreateBookingBody    = body
  }

instance Command ClientV1WorkspacesCreateBooking where
  commandPath    _ = "/v1/workspaces/{workspaceId}/bookings"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WorkspacesCreateBookingHeaders
  commandParams    = Just . clientV1WorkspacesCreateBookingParams
  commandQuery     = clientV1WorkspacesCreateBookingQuery
  commandBody      = clientV1WorkspacesCreateBookingBody
