{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Mark a booking as no-show.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.workspaces.markNoShow
module Amesio.V1.Commands.ClientV1WorkspacesMarkNoShow
  ( ClientV1WorkspacesMarkNoShow(..)
  , clientV1WorkspacesMarkNoShowCommand
  ) where

import           Data.Aeson (Value)
import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Mark a booking as no-show.
data ClientV1WorkspacesMarkNoShow = ClientV1WorkspacesMarkNoShow
  { clientV1WorkspacesMarkNoShowHeaders :: !(Map.Map Text Text)
  , clientV1WorkspacesMarkNoShowParams  :: !(Map.Map Text Text)
  , clientV1WorkspacesMarkNoShowQuery   :: !(Maybe (Map.Map Text Text))
  , clientV1WorkspacesMarkNoShowBody    :: !(Maybe Value)
  } deriving (Show, Eq)

-- | Create a new ClientV1WorkspacesMarkNoShow command.
clientV1WorkspacesMarkNoShowCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> Maybe Value        -- ^ Request body
  -> ClientV1WorkspacesMarkNoShow
clientV1WorkspacesMarkNoShowCommand headers params query body = ClientV1WorkspacesMarkNoShow
  { clientV1WorkspacesMarkNoShowHeaders = headers
  , clientV1WorkspacesMarkNoShowParams  = params
  , clientV1WorkspacesMarkNoShowQuery   = query
  , clientV1WorkspacesMarkNoShowBody    = body
  }

instance Command ClientV1WorkspacesMarkNoShow where
  commandPath    _ = "/v1/workspaces/{workspaceId}/bookings/{bookingId}/no-show"
  commandMethod  _ = "post"
  commandHeaders   = clientV1WorkspacesMarkNoShowHeaders
  commandParams    = Just . clientV1WorkspacesMarkNoShowParams
  commandQuery     = clientV1WorkspacesMarkNoShowQuery
  commandBody      = clientV1WorkspacesMarkNoShowBody
