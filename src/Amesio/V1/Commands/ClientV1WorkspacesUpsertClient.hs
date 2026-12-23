{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Find a client by email, phone or external reference, and fill it or create it.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.upsertWorkspaceClient
module Amesio.V1.Commands.ClientV1WorkspacesUpsertClient
  ( ClientV1WorkspacesUpsertClient(..)
  , clientV1WorkspacesUpsertClientCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Find a client by email, phone or external reference, and fill it or create it.
data ClientV1WorkspacesUpsertClient = ClientV1WorkspacesUpsertClient
  { clientV1WorkspacesUpsertClientHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesUpsertClientParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesUpsertClientQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WorkspacesUpsertClientBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesUpsertClient command.
clientV1WorkspacesUpsertClientCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WorkspacesUpsertClient
clientV1WorkspacesUpsertClientCommand headers params query body = ClientV1WorkspacesUpsertClient
  { clientV1WorkspacesUpsertClientHeaders = headers
  , clientV1WorkspacesUpsertClientParams  = params
  , clientV1WorkspacesUpsertClientQuery   = query
  , clientV1WorkspacesUpsertClientBody    = body
  }

instance Command ClientV1WorkspacesUpsertClient where
  commandPath    _ = "/v1/workspaces/{workspaceId}/clients/upsert"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WorkspacesUpsertClientHeaders
  commandParams    = Just . clientV1WorkspacesUpsertClientParams
  commandQuery     = clientV1WorkspacesUpsertClientQuery
  commandBody      = clientV1WorkspacesUpsertClientBody
