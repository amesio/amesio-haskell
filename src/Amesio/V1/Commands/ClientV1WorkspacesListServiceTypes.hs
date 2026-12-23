{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List workspace service types.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.listServiceTypes
module Amesio.V1.Commands.ClientV1WorkspacesListServiceTypes
  ( ClientV1WorkspacesListServiceTypes(..)
  , clientV1WorkspacesListServiceTypesCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List workspace service types.
data ClientV1WorkspacesListServiceTypes = ClientV1WorkspacesListServiceTypes
  { clientV1WorkspacesListServiceTypesHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesListServiceTypesParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesListServiceTypesQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesListServiceTypes command.
clientV1WorkspacesListServiceTypesCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesListServiceTypes
clientV1WorkspacesListServiceTypesCommand headers params query = ClientV1WorkspacesListServiceTypes
  { clientV1WorkspacesListServiceTypesHeaders = headers
  , clientV1WorkspacesListServiceTypesParams  = params
  , clientV1WorkspacesListServiceTypesQuery   = query
  }

instance Command ClientV1WorkspacesListServiceTypes where
  commandPath    _ = "/v1/workspaces/{workspaceId}/service-types"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesListServiceTypesHeaders
  commandParams    = Just . clientV1WorkspacesListServiceTypesParams
  commandQuery     = clientV1WorkspacesListServiceTypesQuery
  commandBody    _ = Nothing
