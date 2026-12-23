{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Send a test delivery to a webhook subscription.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.testWebhookSubscription
module Amesio.V1.Commands.ClientV1WebhooksTestOne
  ( ClientV1WebhooksTestOne(..)
  , clientV1WebhooksTestOneCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Send a test delivery to a webhook subscription.
data ClientV1WebhooksTestOne = ClientV1WebhooksTestOne
  { clientV1WebhooksTestOneHeaders :: !(Map.Map Text Text)
  , clientV1WebhooksTestOneParams  :: !(Map.Map Text Text)
  , clientV1WebhooksTestOneQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WebhooksTestOne command.
clientV1WebhooksTestOneCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WebhooksTestOne
clientV1WebhooksTestOneCommand headers params query = ClientV1WebhooksTestOne
  { clientV1WebhooksTestOneHeaders = headers
  , clientV1WebhooksTestOneParams  = params
  , clientV1WebhooksTestOneQuery   = query
  }

instance Command ClientV1WebhooksTestOne where
  commandPath    _ = "/v1/integrations/webhooks/{webhookId}/test"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WebhooksTestOneHeaders
  commandParams    = Just . clientV1WebhooksTestOneParams
  commandQuery     = clientV1WebhooksTestOneQuery
  commandBody    _ = Nothing
