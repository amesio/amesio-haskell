{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Delete a webhook subscription.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.deleteWebhookSubscription
module Amesio.V1.Commands.ClientV1WebhooksDeleteOne
  ( ClientV1WebhooksDeleteOne(..)
  , clientV1WebhooksDeleteOneCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Delete a webhook subscription.
data ClientV1WebhooksDeleteOne = ClientV1WebhooksDeleteOne
  { clientV1WebhooksDeleteOneHeaders :: !(Map.Map Text Text)
  , clientV1WebhooksDeleteOneParams  :: !(Map.Map Text Text)
  , clientV1WebhooksDeleteOneQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WebhooksDeleteOne command.
clientV1WebhooksDeleteOneCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WebhooksDeleteOne
clientV1WebhooksDeleteOneCommand headers params query = ClientV1WebhooksDeleteOne
  { clientV1WebhooksDeleteOneHeaders = headers
  , clientV1WebhooksDeleteOneParams  = params
  , clientV1WebhooksDeleteOneQuery   = query
  }

instance Command ClientV1WebhooksDeleteOne where
  commandPath    _ = "/v1/integrations/webhooks/{webhookId}"
  commandMethod  _ = "delete"
  commandHeaders   = clientV1WebhooksDeleteOneHeaders
  commandParams    = Just . clientV1WebhooksDeleteOneParams
  commandQuery     = clientV1WebhooksDeleteOneQuery
  commandBody    _ = Nothing
