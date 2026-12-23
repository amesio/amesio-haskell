{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Change an event the app added.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.apps.updateAddedEvent
module Amesio.V1.Commands.ClientV1AppsUpdateAddedEvent
  ( ClientV1AppsUpdateAddedEvent(..)
  , clientV1AppsUpdateAddedEventCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Change an event the app added.
data ClientV1AppsUpdateAddedEvent = ClientV1AppsUpdateAddedEvent
  { clientV1AppsUpdateAddedEventHeaders :: !(Map.Map Text Text)
  , clientV1AppsUpdateAddedEventParams  :: !(Map.Map Text Text)
  , clientV1AppsUpdateAddedEventQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1AppsUpdateAddedEventBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1AppsUpdateAddedEvent command.
clientV1AppsUpdateAddedEventCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1AppsUpdateAddedEvent
clientV1AppsUpdateAddedEventCommand headers params query body = ClientV1AppsUpdateAddedEvent
  { clientV1AppsUpdateAddedEventHeaders = headers
  , clientV1AppsUpdateAddedEventParams  = params
  , clientV1AppsUpdateAddedEventQuery   = query
  , clientV1AppsUpdateAddedEventBody    = body
  }

instance Command ClientV1AppsUpdateAddedEvent where
  commandPath    _ = "/v1/apps/added-events/{externalRef}"
  commandMethod  _ = "patch"
  commandHeaders   = clientV1AppsUpdateAddedEventHeaders
  commandParams    = Just . clientV1AppsUpdateAddedEventParams
  commandQuery     = clientV1AppsUpdateAddedEventQuery
  commandBody      = clientV1AppsUpdateAddedEventBody
