# FP&A Financial Reporting System

A comprehensive financial reporting system for Financial Planning & Analysis with automated Balance Sheet, Income Statement, and Cash Flow reports.

## Features

- **Automated Financial Reports**: Balance Sheet, Income Statement, Trial Balance
- **Multi-currency Support**: MDL, EUR, USD with exchange rates
- **Financial Ratios**: Automatic calculation of key performance indicators
- **Excel Export**: CSV export for further analysis
- **Romanian Translations**: All financial terms include Romanian explanations

## Database Structure

- `chart_of_accounts_enhanced` - Complete chart of accounts (English & Romanian)
- `financial_transactions_enhanced` - All financial transactions
- `financial_periods` - Fiscal periods management
- `exchange_rates_enhanced` - Historical exchange rates

## Automated Views

- `balance_sheet_report` - Balance Sheet (Bilanț)
- `income_statement_report` - Profit & Loss (Cont de Profit și Pierdere)
- `trial_balance_report` - Trial Balance (Balanța de Verificare)
- `financial_ratios_report` - Financial Ratios (Rate Financiare)

## Quick Start

1. Open SQLite database:
```bash
sqlite3 data/fpa_financial_system.db

1. Generate reports:

```sql
SELECT * FROM balance_sheet_report;
SELECT * FROM income_statement_report;
```

1. Export to Excel:

```bash
python scripts/excel_export.py
```

Requirements

· SQLite3
· Python 3.x (for Excel export)

```
