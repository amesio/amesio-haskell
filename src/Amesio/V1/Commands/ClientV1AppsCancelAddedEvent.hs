{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Cancel an event the app added.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.apps.cancelAddedEvent
module Amesio.V1.Commands.ClientV1AppsCancelAddedEvent
  ( ClientV1AppsCancelAddedEvent(..)
  , clientV1AppsCancelAddedEventCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Cancel an event the app added.
data ClientV1AppsCancelAddedEvent = ClientV1AppsCancelAddedEvent
  { clientV1AppsCancelAddedEventHeaders :: !(Map.Map Text Text)
  , clientV1AppsCancelAddedEventParams  :: !(Map.Map Text Text)
  , clientV1AppsCancelAddedEventQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1AppsCancelAddedEvent command.
clientV1AppsCancelAddedEventCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1AppsCancelAddedEvent
clientV1AppsCancelAddedEventCommand headers params query = ClientV1AppsCancelAddedEvent
  { clientV1AppsCancelAddedEventHeaders = headers
  , clientV1AppsCancelAddedEventParams  = params
  , clientV1AppsCancelAddedEventQuery   = query
  }

instance Command ClientV1AppsCancelAddedEvent where
  commandPath    _ = "/v1/apps/added-events/{externalRef}"
  commandMethod  _ = "delete"
  commandHeaders   = clientV1AppsCancelAddedEventHeaders
  commandParams    = Just . clientV1AppsCancelAddedEventParams
  commandQuery     = clientV1AppsCancelAddedEventQuery
  commandBody    _ = Nothing
