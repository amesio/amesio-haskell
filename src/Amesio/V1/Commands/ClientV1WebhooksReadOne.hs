{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Get a webhook subscription by ID.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.getWebhookSubscription
module Amesio.V1.Commands.ClientV1WebhooksReadOne
  ( ClientV1WebhooksReadOne(..)
  , clientV1WebhooksReadOneCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Get a webhook subscription by ID.
data ClientV1WebhooksReadOne = ClientV1WebhooksReadOne
  { clientV1WebhooksReadOneHeaders :: !(Map.Map Text Text)
  , clientV1WebhooksReadOneParams  :: !(Map.Map Text Text)
  , clientV1WebhooksReadOneQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WebhooksReadOne command.
clientV1WebhooksReadOneCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WebhooksReadOne
clientV1WebhooksReadOneCommand headers params query = ClientV1WebhooksReadOne
  { clientV1WebhooksReadOneHeaders = headers
  , clientV1WebhooksReadOneParams  = params
  , clientV1WebhooksReadOneQuery   = query
  }

instance Command ClientV1WebhooksReadOne where
  commandPath    _ = "/v1/integrations/webhooks/{webhookId}"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WebhooksReadOneHeaders
  commandParams    = Just . clientV1WebhooksReadOneParams
  commandQuery     = clientV1WebhooksReadOneQuery
  commandBody    _ = Nothing
