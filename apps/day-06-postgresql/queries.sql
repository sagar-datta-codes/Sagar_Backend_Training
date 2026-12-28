-- Day 6: PostgreSQL Joins and Aggregate Queries
-- Run against the day6 schema in pgAdmin 4 after populating sample data.

-- 1. INNER JOIN: customers who have at least one account
SELECT
    c.customer_id,
    c.name AS customer_name,
    c.email,
    a.account_id,
    a.account_type,
    a.balance
FROM day6.customers c
INNER JOIN day6.accounts a
    ON c.customer_id = a.customer_id
ORDER BY c.customer_id, a.account_id;

-- 2. LEFT JOIN: all customers, including those with no accounts
SELECT
    c.customer_id,
    c.name AS customer_name,
    c.email,
    a.account_id,
    a.account_type,
    a.balance
FROM day6.customers c
LEFT JOIN day6.accounts a
    ON c.customer_id = a.customer_id
ORDER BY c.customer_id, a.account_id;

-- 3. Customer-wise account count and total balance
-- Uses COUNT(a.account_id) so customers without accounts show 0 instead of 1,
-- and COALESCE(SUM(a.balance), 0.00) to replace NULL sums with 0.00.
SELECT
    c.customer_id,
    c.name AS customer_name,
    COUNT(a.account_id) AS account_count,
    COALESCE(SUM(a.balance), 0.00) AS total_balance
FROM day6.customers c
LEFT JOIN day6.accounts a
    ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.name
ORDER BY c.customer_id;

-- 4. Transaction totals grouped by account_id and transaction_type
SELECT
    t.account_id,
    t.transaction_type,
    COUNT(*) AS transaction_count,
    SUM(t.amount) AS total_amount
FROM day6.transactions t
GROUP BY t.account_id, t.transaction_type
ORDER BY t.account_id, t.transaction_type;
