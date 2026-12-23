{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Write a staff member's time off under the app's own reference.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.staff.upsertStaffTimeOff
module Amesio.V1.Commands.ClientV1StaffUpsertTimeOff
  ( ClientV1StaffUpsertTimeOff(..)
  , clientV1StaffUpsertTimeOffCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Write a staff member's time off under the app's own reference.
data ClientV1StaffUpsertTimeOff = ClientV1StaffUpsertTimeOff
  { clientV1StaffUpsertTimeOffHeaders :: !(Map.Map Text Text)
  , clientV1StaffUpsertTimeOffParams  :: !(Map.Map Text Text)
  , clientV1StaffUpsertTimeOffQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1StaffUpsertTimeOffBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1StaffUpsertTimeOff command.
clientV1StaffUpsertTimeOffCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1StaffUpsertTimeOff
clientV1StaffUpsertTimeOffCommand headers params query body = ClientV1StaffUpsertTimeOff
  { clientV1StaffUpsertTimeOffHeaders = headers
  , clientV1StaffUpsertTimeOffParams  = params
  , clientV1StaffUpsertTimeOffQuery   = query
  , clientV1StaffUpsertTimeOffBody    = body
  }

instance Command ClientV1StaffUpsertTimeOff where
  commandPath    _ = "/v1/workspaces/{workspaceId}/staff/{memberId}/time-off/{externalRef}"
  commandMethod  _ = "put"
  commandHeaders   = clientV1StaffUpsertTimeOffHeaders
  commandParams    = Just . clientV1StaffUpsertTimeOffParams
  commandQuery     = clientV1StaffUpsertTimeOffQuery
  commandBody      = clientV1StaffUpsertTimeOffBody
