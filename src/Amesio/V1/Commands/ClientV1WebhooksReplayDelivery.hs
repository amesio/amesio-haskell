{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Send a past delivery to the subscription again.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.replayWebhookDelivery
module Amesio.V1.Commands.ClientV1WebhooksReplayDelivery
  ( ClientV1WebhooksReplayDelivery(..)
  , clientV1WebhooksReplayDeliveryCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Send a past delivery to the subscription again.
data ClientV1WebhooksReplayDelivery = ClientV1WebhooksReplayDelivery
  { clientV1WebhooksReplayDeliveryHeaders :: !(Map.Map Text Text)
  , clientV1WebhooksReplayDeliveryParams  :: !(Map.Map Text Text)
  , clientV1WebhooksReplayDeliveryQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WebhooksReplayDelivery command.
clientV1WebhooksReplayDeliveryCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WebhooksReplayDelivery
clientV1WebhooksReplayDeliveryCommand headers params query = ClientV1WebhooksReplayDelivery
  { clientV1WebhooksReplayDeliveryHeaders = headers
  , clientV1WebhooksReplayDeliveryParams  = params
  , clientV1WebhooksReplayDeliveryQuery   = query
  }

instance Command ClientV1WebhooksReplayDelivery where
  commandPath    _ = "/v1/integrations/webhooks/{webhookId}/deliveries/{deliveryId}/replay"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WebhooksReplayDeliveryHeaders
  commandParams    = Just . clientV1WebhooksReplayDeliveryParams
  commandQuery     = clientV1WebhooksReplayDeliveryQuery
  commandBody    _ = Nothing
