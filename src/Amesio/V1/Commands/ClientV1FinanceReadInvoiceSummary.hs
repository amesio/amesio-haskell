{-# LANGUAGE OverloadedStrings #-}

-- Copyright (c) Amesio <support@amesio.com>

-- | Get one workspace invoice without the payer.
--
-- See: https://amesio.com/business/docs/api/operation/client.v1.finance.getWorkspaceInvoiceSummary
module Amesio.V1.Commands.ClientV1FinanceReadInvoiceSummary
  ( ClientV1FinanceReadInvoiceSummary(..)
  , clientV1FinanceReadInvoiceSummaryCommand
  ) where

import qualified Data.Map.Strict as Map
import           Data.Text (Text)
import           Amesio.V1.Command (Command(..))

-- | Get one workspace invoice without the payer.
data ClientV1FinanceReadInvoiceSummary = ClientV1FinanceReadInvoiceSummary
  { clientV1FinanceReadInvoiceSummaryHeaders :: !(Map.Map Text Text)
  , clientV1FinanceReadInvoiceSummaryParams  :: !(Map.Map Text Text)
  , clientV1FinanceReadInvoiceSummaryQuery   :: !(Maybe (Map.Map Text Text))
  } deriving (Show, Eq)

-- | Create a new ClientV1FinanceReadInvoiceSummary command.
clientV1FinanceReadInvoiceSummaryCommand
  :: Map.Map Text Text  -- ^ Request headers including authorization
  -> Map.Map Text Text  -- ^ Path parameters
  -> Maybe (Map.Map Text Text)  -- ^ Query string parameters
  -> ClientV1FinanceReadInvoiceSummary
clientV1FinanceReadInvoiceSummaryCommand headers params query = ClientV1FinanceReadInvoiceSummary
  { clientV1FinanceReadInvoiceSummaryHeaders = headers
  , clientV1FinanceReadInvoiceSummaryParams  = params
  , clientV1FinanceReadInvoiceSummaryQuery   = query
  }

instance Command ClientV1FinanceReadInvoiceSummary where
  commandPath    _ = "/v1/workspaces/{workspaceId}/invoice-summaries/{invoiceId}"
  commandMethod  _ = "get"
  commandHeaders   = clientV1FinanceReadInvoiceSummaryHeaders
  commandParams    = Just . clientV1FinanceReadInvoiceSummaryParams
  commandQuery     = clientV1FinanceReadInvoiceSummaryQuery
  commandBody    _ = Nothing
