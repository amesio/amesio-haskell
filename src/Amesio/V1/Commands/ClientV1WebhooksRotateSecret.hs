{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Rotate the signing secret of a webhook subscription.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.webhooks.rotateWebhookSecret
module Amesio.V1.Commands.ClientV1WebhooksRotateSecret
  ( ClientV1WebhooksRotateSecret(..)
  , clientV1WebhooksRotateSecretCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Rotate the signing secret of a webhook subscription.
data ClientV1WebhooksRotateSecret = ClientV1WebhooksRotateSecret
  { clientV1WebhooksRotateSecretHeaders :: !(Map.Map Text Text)
  , clientV1WebhooksRotateSecretParams  :: !(Map.Map Text Text)
  , clientV1WebhooksRotateSecretQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WebhooksRotateSecretBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WebhooksRotateSecret command.
clientV1WebhooksRotateSecretCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WebhooksRotateSecret
clientV1WebhooksRotateSecretCommand headers params query body = ClientV1WebhooksRotateSecret
  { clientV1WebhooksRotateSecretHeaders = headers
  , clientV1WebhooksRotateSecretParams  = params
  , clientV1WebhooksRotateSecretQuery   = query
  , clientV1WebhooksRotateSecretBody    = body
  }

instance Command ClientV1WebhooksRotateSecret where
  commandPath    _ = "/v1/integrations/webhooks/{webhookId}/rotate-secret"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WebhooksRotateSecretHeaders
  commandParams    = Just . clientV1WebhooksRotateSecretParams
  commandQuery     = clientV1WebhooksRotateSecretQuery
  commandBody      = clientV1WebhooksRotateSecretBody
