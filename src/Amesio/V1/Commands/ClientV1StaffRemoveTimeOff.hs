{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Withdraw time off the app wrote.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.staff.removeStaffTimeOff
module Amesio.V1.Commands.ClientV1StaffRemoveTimeOff
  ( ClientV1StaffRemoveTimeOff(..)
  , clientV1StaffRemoveTimeOffCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Withdraw time off the app wrote.
data ClientV1StaffRemoveTimeOff = ClientV1StaffRemoveTimeOff
  { clientV1StaffRemoveTimeOffHeaders :: !(Map.Map Text Text)
  , clientV1StaffRemoveTimeOffParams  :: !(Map.Map Text Text)
  , clientV1StaffRemoveTimeOffQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1StaffRemoveTimeOff command.
clientV1StaffRemoveTimeOffCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1StaffRemoveTimeOff
clientV1StaffRemoveTimeOffCommand headers params query = ClientV1StaffRemoveTimeOff
  { clientV1StaffRemoveTimeOffHeaders = headers
  , clientV1StaffRemoveTimeOffParams  = params
  , clientV1StaffRemoveTimeOffQuery   = query
  }

instance Command ClientV1StaffRemoveTimeOff where
  commandPath    _ = "/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}"
  commandMethod  _ = "delete"
  commandHeaders   = clientV1StaffRemoveTimeOffHeaders
  commandParams    = Just . clientV1StaffRemoveTimeOffParams
  commandQuery     = clientV1StaffRemoveTimeOffQuery
  commandBody    _ = Nothing
