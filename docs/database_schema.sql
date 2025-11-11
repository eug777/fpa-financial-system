-- FP&A Financial System Database Schema
-- Complete setup for financial reporting

-- Chart of Accounts Table
CREATE TABLE IF NOT EXISTS chart_of_accounts_enhanced (
    account_id INTEGER PRIMARY KEY AUTOINCREMENT,
    account_code TEXT UNIQUE NOT NULL,
    account_name_en TEXT NOT NULL,
    account_name_ro TEXT,
    account_type TEXT NOT NULL,
    financial_statement TEXT,
    category TEXT,
    parent_account_id INTEGER,
    is_active BOOLEAN DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (parent_account_id) REFERENCES chart_of_accounts_enhanced(account_id)
);

-- Financial Transactions Table
CREATE TABLE IF NOT EXISTS financial_transactions_enhanced (
    transaction_id INTEGER PRIMARY KEY AUTOINCREMENT,
    transaction_date DATE NOT NULL,
    account_id INTEGER NOT NULL,
    period_id INTEGER,
    amount DECIMAL(15,2) NOT NULL,
    base_currency TEXT DEFAULT 'MDL',
    transaction_currency TEXT DEFAULT 'MDL',
    exchange_rate DECIMAL(10,4) DEFAULT 1.0,
    description TEXT,
    transaction_type TEXT,
    department TEXT,
    project_code TEXT,
    reference_number TEXT,
    status TEXT DEFAULT 'posted',
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_by TEXT DEFAULT 'system',
    FOREIGN KEY (account_id) REFERENCES chart_of_accounts_enhanced(account_id)
);

-- Financial Periods Table
CREATE TABLE IF NOT EXISTS financial_periods (
    period_id INTEGER PRIMARY KEY AUTOINCREMENT,
    fiscal_year INTEGER NOT NULL,
    period_name TEXT NOT NULL,
    period_type TEXT NOT NULL,
    period_number INTEGER,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status TEXT DEFAULT 'open',
    is_adjustment_period BOOLEAN DEFAULT 0,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(fiscal_year, period_type, period_number)
);

-- Exchange Rates Table
CREATE TABLE IF NOT EXISTS exchange_rates_enhanced (
    rate_id INTEGER PRIMARY KEY AUTOINCREMENT,
    from_currency TEXT NOT NULL,
    to_currency TEXT NOT NULL,
    exchange_rate DECIMAL(10,6) NOT NULL,
    rate_date DATE NOT NULL,
    rate_type TEXT DEFAULT 'official',
    source TEXT DEFAULT 'curs.md',
    is_active BOOLEAN DEFAULT 1,
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(from_currency, to_currency, rate_date)
);
