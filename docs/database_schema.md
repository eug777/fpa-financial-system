# Database Schema Documentation

## Tables

### chart_of_accounts_enhanced
Complete chart of accounts according to international standards.
- `account_code` - Unique account code (e.g., 1000, 2000)
- `account_name_en` - English account name
- `account_name_ro` - Romanian account name (denumire cont în română)
- `account_type` - asset, liability, equity, revenue, expense
- `financial_statement` - balance_sheet, income_statement
- `category` - Detailed categorization

### financial_transactions_enhanced
All financial transactions with double-entry accounting.
- `amount` - Positive for assets/revenues, negative for liabilities/expenses
- `base_currency` - Accounting currency (MDL)
- `transaction_currency` - Original transaction currency
- `exchange_rate` - Conversion rate for multi-currency transactions

### financial_periods
Fiscal period management.
- `fiscal_year` - Financial year
- `period_type` - month, quarter, year
- `status` - open, closed, locked

### exchange_rates_enhanced
Historical exchange rates for currency conversion.
- `from_currency` / `to_currency` - Currency pair
- `exchange_rate` - Conversion rate
- `rate_date` - Effective date

## Views

### balance_sheet_report
Automated Balance Sheet with assets, liabilities, and equity.

### income_statement_report
Profit & Loss statement with revenues and expenses.

### trial_balance_report
Trial balance to verify Debits = Credits.

### financial_ratios_report
Key financial ratios for performance analysis.
