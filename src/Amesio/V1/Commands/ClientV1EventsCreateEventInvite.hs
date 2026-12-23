{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Invite a user to an event.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.events.createEventInvite
module Amesio.V1.Commands.ClientV1EventsCreateEventInvite
  ( ClientV1EventsCreateEventInvite(..)
  , clientV1EventsCreateEventInviteCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Invite a user to an event.
data ClientV1EventsCreateEventInvite = ClientV1EventsCreateEventInvite
  { clientV1EventsCreateEventInviteHeaders :: !(Map.Map Text Text)
  , clientV1EventsCreateEventInviteParams  :: !(Map.Map Text Text)
  , clientV1EventsCreateEventInviteQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1EventsCreateEventInviteBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1EventsCreateEventInvite command.
clientV1EventsCreateEventInviteCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1EventsCreateEventInvite
clientV1EventsCreateEventInviteCommand headers params query body = ClientV1EventsCreateEventInvite
  { clientV1EventsCreateEventInviteHeaders = headers
  , clientV1EventsCreateEventInviteParams  = params
  , clientV1EventsCreateEventInviteQuery   = query
  , clientV1EventsCreateEventInviteBody    = body
  }

instance Command ClientV1EventsCreateEventInvite where
  commandPath    _ = "/v1/events/{eventId}/invites"
  commandMethod  _ = "post"
  commandHeaders   = clientV1EventsCreateEventInviteHeaders
  commandParams    = Just . clientV1EventsCreateEventInviteParams
  commandQuery     = clientV1EventsCreateEventInviteQuery
  commandBody      = clientV1EventsCreateEventInviteBody
