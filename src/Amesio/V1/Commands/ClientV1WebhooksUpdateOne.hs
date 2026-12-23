{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Partial update of a webhook subscription.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.updateWebhookSubscription
module Amesio.V1.Commands.ClientV1WebhooksUpdateOne
  ( ClientV1WebhooksUpdateOne(..)
  , clientV1WebhooksUpdateOneCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Partial update of a webhook subscription.
data ClientV1WebhooksUpdateOne = ClientV1WebhooksUpdateOne
  { clientV1WebhooksUpdateOneHeaders :: !(Map.Map Text Text)
  , clientV1WebhooksUpdateOneParams  :: !(Map.Map Text Text)
  , clientV1WebhooksUpdateOneQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WebhooksUpdateOneBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WebhooksUpdateOne command.
clientV1WebhooksUpdateOneCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WebhooksUpdateOne
clientV1WebhooksUpdateOneCommand headers params query body = ClientV1WebhooksUpdateOne
  { clientV1WebhooksUpdateOneHeaders = headers
  , clientV1WebhooksUpdateOneParams  = params
  , clientV1WebhooksUpdateOneQuery   = query
  , clientV1WebhooksUpdateOneBody    = body
  }

instance Command ClientV1WebhooksUpdateOne where
  commandPath    _ = "/v1/integrations/webhooks/{webhookId}"
  commandMethod  _ = "patch"
  commandHeaders   = clientV1WebhooksUpdateOneHeaders
  commandParams    = Just . clientV1WebhooksUpdateOneParams
  commandQuery     = clientV1WebhooksUpdateOneQuery
  commandBody      = clientV1WebhooksUpdateOneBody
