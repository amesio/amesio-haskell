{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Create a new calendar event.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.events.createEvent
module Amesio.V1.Commands.ClientV1EventsCreateEvent
  ( ClientV1EventsCreateEvent(..)
  , clientV1EventsCreateEventCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Create a new calendar event.
data ClientV1EventsCreateEvent = ClientV1EventsCreateEvent
  { clientV1EventsCreateEventHeaders :: !(Map.Map Text Text)
  , clientV1EventsCreateEventParams  :: !(Map.Map Text Text)
  , clientV1EventsCreateEventQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1EventsCreateEventBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1EventsCreateEvent command.
clientV1EventsCreateEventCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1EventsCreateEvent
clientV1EventsCreateEventCommand headers params query body = ClientV1EventsCreateEvent
  { clientV1EventsCreateEventHeaders = headers
  , clientV1EventsCreateEventParams  = params
  , clientV1EventsCreateEventQuery   = query
  , clientV1EventsCreateEventBody    = body
  }

instance Command ClientV1EventsCreateEvent where
  commandPath    _ = "/v1/events"
  commandMethod  _ = "post"
  commandHeaders   = clientV1EventsCreateEventHeaders
  commandParams    = Just . clientV1EventsCreateEventParams
  commandQuery     = clientV1EventsCreateEventQuery
  commandBody      = clientV1EventsCreateEventBody
