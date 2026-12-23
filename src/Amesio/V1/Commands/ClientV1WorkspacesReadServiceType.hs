{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Read one service.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.readServiceType
module Amesio.V1.Commands.ClientV1WorkspacesReadServiceType
  ( ClientV1WorkspacesReadServiceType(..)
  , clientV1WorkspacesReadServiceTypeCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Read one service.
data ClientV1WorkspacesReadServiceType = ClientV1WorkspacesReadServiceType
  { clientV1WorkspacesReadServiceTypeHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesReadServiceTypeParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesReadServiceTypeQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesReadServiceType command.
clientV1WorkspacesReadServiceTypeCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1WorkspacesReadServiceType
clientV1WorkspacesReadServiceTypeCommand headers params query = ClientV1WorkspacesReadServiceType
  { clientV1WorkspacesReadServiceTypeHeaders = headers
  , clientV1WorkspacesReadServiceTypeParams  = params
  , clientV1WorkspacesReadServiceTypeQuery   = query
  }

instance Command ClientV1WorkspacesReadServiceType where
  commandPath    _ = "/v1/workspaces/{workspaceId}/service-types/{serviceTypeId}"
  commandMethod  _ = "get"
  commandHeaders   = clientV1WorkspacesReadServiceTypeHeaders
  commandParams    = Just . clientV1WorkspacesReadServiceTypeParams
  commandQuery     = clientV1WorkspacesReadServiceTypeQuery
  commandBody    _ = Nothing
