{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Create a webhook subscription.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.createWebhookSubscription
module Amesio.V1.Commands.ClientV1WebhooksCreateOne
  ( ClientV1WebhooksCreateOne(..)
  , clientV1WebhooksCreateOneCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Create a webhook subscription.
data ClientV1WebhooksCreateOne = ClientV1WebhooksCreateOne
  { clientV1WebhooksCreateOneHeaders :: !(Map.Map Text Text)
  , clientV1WebhooksCreateOneParams  :: !(Map.Map Text Text)
  , clientV1WebhooksCreateOneQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WebhooksCreateOneBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WebhooksCreateOne command.
clientV1WebhooksCreateOneCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WebhooksCreateOne
clientV1WebhooksCreateOneCommand headers params query body = ClientV1WebhooksCreateOne
  { clientV1WebhooksCreateOneHeaders = headers
  , clientV1WebhooksCreateOneParams  = params
  , clientV1WebhooksCreateOneQuery   = query
  , clientV1WebhooksCreateOneBody    = body
  }

instance Command ClientV1WebhooksCreateOne where
  commandPath    _ = "/v1/integrations/webhooks"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WebhooksCreateOneHeaders
  commandParams    = Just . clientV1WebhooksCreateOneParams
  commandQuery     = clientV1WebhooksCreateOneQuery
  commandBody      = clientV1WebhooksCreateOneBody
