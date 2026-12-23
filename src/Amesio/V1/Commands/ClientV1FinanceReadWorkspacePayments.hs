{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List a workspace's payments (paginated).
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.finance.listWorkspacePayments
module Amesio.V1.Commands.ClientV1FinanceReadWorkspacePayments
  ( ClientV1FinanceReadWorkspacePayments(..)
  , clientV1FinanceReadWorkspacePaymentsCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List a workspace's payments (paginated).
data ClientV1FinanceReadWorkspacePayments = ClientV1FinanceReadWorkspacePayments
  { clientV1FinanceReadWorkspacePaymentsHeaders :: !(Map.Map Text Text)
  , clientV1FinanceReadWorkspacePaymentsParams  :: !(Map.Map Text Text)
  , clientV1FinanceReadWorkspacePaymentsQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1FinanceReadWorkspacePayments command.
clientV1FinanceReadWorkspacePaymentsCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1FinanceReadWorkspacePayments
clientV1FinanceReadWorkspacePaymentsCommand headers params query = ClientV1FinanceReadWorkspacePayments
  { clientV1FinanceReadWorkspacePaymentsHeaders = headers
  , clientV1FinanceReadWorkspacePaymentsParams  = params
  , clientV1FinanceReadWorkspacePaymentsQuery   = query
  }

instance Command ClientV1FinanceReadWorkspacePayments where
  commandPath    _ = "/v1/workspaces/{workspaceId}/payments"
  commandMethod  _ = "get"
  commandHeaders   = clientV1FinanceReadWorkspacePaymentsHeaders
  commandParams    = Just . clientV1FinanceReadWorkspacePaymentsParams
  commandQuery     = clientV1FinanceReadWorkspacePaymentsQuery
  commandBody    _ = Nothing
