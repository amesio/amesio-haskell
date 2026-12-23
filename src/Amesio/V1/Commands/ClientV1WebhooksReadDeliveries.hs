{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List the delivery history of a webhook subscription (paginated).
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.listWebhookDeliveries
module Amesio.V1.Commands.ClientV1WebhooksReadDeliveries
  ( ClientV1WebhooksReadDeliveries(..)
  , clientV1WebhooksReadDeliveriesCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List the delivery history of a webhook subscription (paginated).
data ClientV1WebhooksReadDeliveries = ClientV1WebhooksReadDeliveries
  { clientV1WebhooksReadDeliveriesHeaders :: !(Map.Map Text Text)
  , clientV1WebhooksReadDeliveriesParams  :: !(Map.Map Text Text)
  , clientV1WebhooksReadDeliveriesQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WebhooksReadDeliveries command.
clientV1WebhooksReadDeliveriesCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WebhooksReadDeliveries
clientV1WebhooksReadDeliveriesCommand headers params query = ClientV1WebhooksReadDeliveries
  { clientV1WebhooksReadDeliveriesHeaders = headers
  , clientV1WebhooksReadDeliveriesParams  = params
  , clientV1WebhooksReadDeliveriesQuery   = query
  }

instance Command ClientV1WebhooksReadDeliveries where
  commandPath    _ = "/v1/integrations/webhooks/{webhookId}/deliveries"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WebhooksReadDeliveriesHeaders
  commandParams    = Just . clientV1WebhooksReadDeliveriesParams
  commandQuery     = clientV1WebhooksReadDeliveriesQuery
  commandBody    _ = Nothing
