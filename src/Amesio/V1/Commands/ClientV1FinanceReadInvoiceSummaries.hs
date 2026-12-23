{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | List a workspace's invoices without the payer (paginated).
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.finance.listWorkspaceInvoiceSummaries
module Amesio.V1.Commands.ClientV1FinanceReadInvoiceSummaries
  ( ClientV1FinanceReadInvoiceSummaries(..)
  , clientV1FinanceReadInvoiceSummariesCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | List a workspace's invoices without the payer (paginated).
data ClientV1FinanceReadInvoiceSummaries = ClientV1FinanceReadInvoiceSummaries
  { clientV1FinanceReadInvoiceSummariesHeaders :: !(Map.Map Text Text)
  , clientV1FinanceReadInvoiceSummariesParams  :: !(Map.Map Text Text)
  , clientV1FinanceReadInvoiceSummariesQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1FinanceReadInvoiceSummaries command.
clientV1FinanceReadInvoiceSummariesCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1FinanceReadInvoiceSummaries
clientV1FinanceReadInvoiceSummariesCommand headers params query = ClientV1FinanceReadInvoiceSummaries
  { clientV1FinanceReadInvoiceSummariesHeaders = headers
  , clientV1FinanceReadInvoiceSummariesParams  = params
  , clientV1FinanceReadInvoiceSummariesQuery   = query
  }

instance Command ClientV1FinanceReadInvoiceSummaries where
  commandPath    _ = "/v1/workspaces/{workspaceId}/invoice-summaries"
  commandMethod  _ = "get"
  commandHeaders   = clientV1FinanceReadInvoiceSummariesHeaders
  commandParams    = Just . clientV1FinanceReadInvoiceSummariesParams
  commandQuery     = clientV1FinanceReadInvoiceSummariesQuery
  commandBody    _ = Nothing
