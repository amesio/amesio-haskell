{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List a client's bookings.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceClientBookings
module Amesio.V1.Commands.ClientV1WorkspacesReadClientBookings
  ( ClientV1WorkspacesReadClientBookings(..)
  , clientV1WorkspacesReadClientBookingsCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List a client's bookings.
data ClientV1WorkspacesReadClientBookings = ClientV1WorkspacesReadClientBookings
  { clientV1WorkspacesReadClientBookingsHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesReadClientBookingsParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesReadClientBookingsQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesReadClientBookings command.
clientV1WorkspacesReadClientBookingsCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesReadClientBookings
clientV1WorkspacesReadClientBookingsCommand headers params query = ClientV1WorkspacesReadClientBookings
  { clientV1WorkspacesReadClientBookingsHeaders = headers
  , clientV1WorkspacesReadClientBookingsParams  = params
  , clientV1WorkspacesReadClientBookingsQuery   = query
  }

instance Command ClientV1WorkspacesReadClientBookings where
  commandPath    _ = "/v1/workspaces/{workspaceId}/clients/{clientId}/bookings"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesReadClientBookingsHeaders
  commandParams    = Just . clientV1WorkspacesReadClientBookingsParams
  commandQuery     = clientV1WorkspacesReadClientBookingsQuery
  commandBody    _ = Nothing
