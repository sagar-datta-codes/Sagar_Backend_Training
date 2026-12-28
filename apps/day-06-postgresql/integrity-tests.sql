-- Day 6: PostgreSQL Negative Integrity Test Cases
-- Run each statement individually in pgAdmin 4.
-- Every statement below is intentionally designed to FAIL due to a constraint violation.
-- Adjust placeholder email/IDs/type literals if needed to match your local day6 data and CHECK lists.

-- Test 1: Duplicate customer email
-- Precondition: A customer with 'existing@example.com' already exists in day6.customers.
-- Expected violation: UNIQUE constraint uq_customers_email (SQLSTATE 23505 - unique_violation).
-- Expected outcome: INSERT rejected because email values must be unique across customers.
INSERT INTO day6.customers (name, email)
VALUES ('Duplicate Email Test', 'existing@example.com');

-- Test 2: Negative account balance
-- Precondition: customer_id 1 exists in day6.customers.
-- Expected violation: CHECK constraint chk_accounts_balance (SQLSTATE 23514 - check_violation).
-- Expected outcome: INSERT rejected because balance must be >= 0.
INSERT INTO day6.accounts (customer_id, account_type, balance)
VALUES (1, 'SAVINGS', -100.00);

-- Test 3: Nonexistent customer ID
-- Precondition: customer_id 99999 does not exist in day6.customers.
-- Expected violation: FOREIGN KEY constraint fk_accounts_customer (SQLSTATE 23503 - foreign_key_violation).
-- Expected outcome: INSERT rejected because customer_id must reference an existing row in day6.customers.
INSERT INTO day6.accounts (customer_id, account_type, balance)
VALUES (99999, 'SAVINGS', 500.00);

-- Test 4: Zero transaction amount
-- Precondition: account_id 1 exists in day6.accounts.
-- Expected violation: CHECK constraint chk_transactions_amount (SQLSTATE 23514 - check_violation).
-- Expected outcome: INSERT rejected because amount must be > 0.
INSERT INTO day6.transactions (account_id, transaction_type, amount)
VALUES (1, 'DEPOSIT', 0.00);
