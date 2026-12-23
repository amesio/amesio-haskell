{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List the time off the calling app wrote.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.staff.listStaffTimeOff
module Amesio.V1.Commands.ClientV1StaffReadTimeOff
  ( ClientV1StaffReadTimeOff(..)
  , clientV1StaffReadTimeOffCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List the time off the calling app wrote.
data ClientV1StaffReadTimeOff = ClientV1StaffReadTimeOff
  { clientV1StaffReadTimeOffHeaders :: !(Map.Map Text Text)
  , clientV1StaffReadTimeOffParams  :: !(Map.Map Text Text)
  , clientV1StaffReadTimeOffQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1StaffReadTimeOff command.
clientV1StaffReadTimeOffCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1StaffReadTimeOff
clientV1StaffReadTimeOffCommand headers params query = ClientV1StaffReadTimeOff
  { clientV1StaffReadTimeOffHeaders = headers
  , clientV1StaffReadTimeOffParams  = params
  , clientV1StaffReadTimeOffQuery   = query
  }

instance Command ClientV1StaffReadTimeOff where
  commandPath    _ = "/v1/workspaces/{workspaceId}/staff/time-off"
  commandMethod  _ = "get"
  commandHeaders   = clientV1StaffReadTimeOffHeaders
  commandParams    = Just . clientV1StaffReadTimeOffParams
  commandQuery     = clientV1StaffReadTimeOffQuery
  commandBody    _ = Nothing
