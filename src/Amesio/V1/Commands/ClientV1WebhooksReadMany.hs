{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List all webhook subscriptions.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.listWebhookSubscriptions
module Amesio.V1.Commands.ClientV1WebhooksReadMany
  ( ClientV1WebhooksReadMany(..)
  , clientV1WebhooksReadManyCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List all webhook subscriptions.
data ClientV1WebhooksReadMany = ClientV1WebhooksReadMany
  { clientV1WebhooksReadManyHeaders :: !(Map.Map Text Text)
  , clientV1WebhooksReadManyParams  :: !(Map.Map Text Text)
  , clientV1WebhooksReadManyQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WebhooksReadMany command.
clientV1WebhooksReadManyCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WebhooksReadMany
clientV1WebhooksReadManyCommand headers params query = ClientV1WebhooksReadMany
  { clientV1WebhooksReadManyHeaders = headers
  , clientV1WebhooksReadManyParams  = params
  , clientV1WebhooksReadManyQuery   = query
  }

instance Command ClientV1WebhooksReadMany where
  commandPath    _ = "/v1/integrations/webhooks"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WebhooksReadManyHeaders
  commandParams    = Just . clientV1WebhooksReadManyParams
  commandQuery     = clientV1WebhooksReadManyQuery
  commandBody    _ = Nothing
