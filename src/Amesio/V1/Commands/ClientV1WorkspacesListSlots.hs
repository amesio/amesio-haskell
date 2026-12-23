{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List the times a service can be booked.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listWorkspaceSlots
module Amesio.V1.Commands.ClientV1WorkspacesListSlots
  ( ClientV1WorkspacesListSlots(..)
  , clientV1WorkspacesListSlotsCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List the times a service can be booked.
data ClientV1WorkspacesListSlots = ClientV1WorkspacesListSlots
  { clientV1WorkspacesListSlotsHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesListSlotsParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesListSlotsQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesListSlots command.
clientV1WorkspacesListSlotsCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesListSlots
clientV1WorkspacesListSlotsCommand headers params query = ClientV1WorkspacesListSlots
  { clientV1WorkspacesListSlotsHeaders = headers
  , clientV1WorkspacesListSlotsParams  = params
  , clientV1WorkspacesListSlotsQuery   = query
  }

instance Command ClientV1WorkspacesListSlots where
  commandPath    _ = "/v1/workspaces/{workspaceId}/slots"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesListSlotsHeaders
  commandParams    = Just . clientV1WorkspacesListSlotsParams
  commandQuery     = clientV1WorkspacesListSlotsQuery
  commandBody    _ = Nothing
