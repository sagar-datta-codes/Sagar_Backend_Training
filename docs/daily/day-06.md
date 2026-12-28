# Day 06 – PostgreSQL Schema, Joins and Integrity Constraints

**Tool used:** pgAdmin 4 (completed manually)  
**Schema:** `day6`  
**SQL files:** [`apps/day-06-postgresql/`](../../apps/day-06-postgresql/)

---

## 1. Objective

Design and implement a relational PostgreSQL schema (`day6`) for customers, accounts, and transactions with data-integrity constraints, then practice multi-table joins, aggregations, and negative constraint testing using pgAdmin 4.

---

## 2. Database Schema and Tables

All tables live inside the `day6` schema. Full DDL is saved in [`schema.sql`](../../apps/day-06-postgresql/schema.sql).

### `day6.customers`

Stores customer records.

| Column | Type | Constraints | Purpose |
|---|---|---|---|
| `customer_id` | `BIGINT` | `PRIMARY KEY`, `GENERATED ALWAYS AS IDENTITY` | Auto-generated customer identifier |
| `name` | `VARCHAR(100)` | `NOT NULL` | Customer name |
| `email` | `VARCHAR(255)` | `NOT NULL`, `UNIQUE` | Unique customer email address |
| `created_at` | `TIMESTAMPTZ` | `NOT NULL`, `DEFAULT CURRENT_TIMESTAMP` | Row creation timestamp |

### `day6.accounts`

Stores accounts owned by customers.

| Column | Type | Constraints | Purpose |
|---|---|---|---|
| `account_id` | `BIGINT` | `PRIMARY KEY`, `GENERATED ALWAYS AS IDENTITY` | Auto-generated account identifier |
| `customer_id` | `BIGINT` | `NOT NULL`, `FOREIGN KEY -> day6.customers(customer_id)` | Owning customer reference |
| `account_type` | `VARCHAR(20)` | `NOT NULL`, `CHECK (account_type IN ('SAVINGS', 'CURRENT'))` | Type of account |
| `balance` | `NUMERIC(12, 2)` | `NOT NULL`, `DEFAULT 0.00`, `CHECK (balance >= 0)` | Current account balance (non-negative) |
| `created_at` | `TIMESTAMPTZ` | `NOT NULL`, `DEFAULT CURRENT_TIMESTAMP` | Row creation timestamp |

### `day6.transactions`

Stores transactions recorded against an account.

| Column | Type | Constraints | Purpose |
|---|---|---|---|
| `transaction_id` | `BIGINT` | `PRIMARY KEY`, `GENERATED ALWAYS AS IDENTITY` | Auto-generated transaction identifier |
| `account_id` | `BIGINT` | `NOT NULL`, `FOREIGN KEY -> day6.accounts(account_id)` | Target account reference |
| `transaction_type` | `VARCHAR(20)` | `NOT NULL`, `CHECK` | Type of transaction |
| `amount` | `NUMERIC(12, 2)` | `NOT NULL`, `CHECK (amount > 0)` | Positive transaction amount |
| `created_at` | `TIMESTAMPTZ` | `NOT NULL`, `DEFAULT CURRENT_TIMESTAMP` | Row creation timestamp |

> **Note:** `account_type` allows `'SAVINGS'` and `'CURRENT'`. `transaction_type` in `schema.sql` is written as `('DEPOSIT', 'WITHDRAWAL')`; update that list only if your pgAdmin 4 DDL used different values.

---

## 3. Entity-Relationship Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ACCOUNTS : owns
    ACCOUNTS ||--o{ TRANSACTIONS : records

    CUSTOMERS {
        bigint customer_id PK
        varchar name
        varchar email UK
        timestamptz created_at
    }

    ACCOUNTS {
        bigint account_id PK
        bigint customer_id FK
        varchar account_type
        numeric balance
        timestamptz created_at
    }

    TRANSACTIONS {
        bigint transaction_id PK
        bigint account_id FK
        varchar transaction_type
        numeric amount
        timestamptz created_at
    }
```

---

## 4. Primary Key and Foreign Key Relationships

- **`CUSTOMERS` 1-to-many `ACCOUNTS`:** One customer can own zero or more accounts. Each account must belong to an existing customer via `fk_accounts_customer` (`day6.accounts.customer_id` → `day6.customers.customer_id`).
- **`ACCOUNTS` 1-to-many `TRANSACTIONS`:** One account can record zero or more transactions. Each transaction must belong to an existing account via `fk_transactions_account` (`day6.transactions.account_id` → `day6.accounts.account_id`).
- All three primary keys (`customer_id`, `account_id`, `transaction_id`) use PostgreSQL identity columns (`GENERATED ALWAYS AS IDENTITY`).

---

## 5. Constraints Summary

| Constraint Type | Where Used | Purpose |
|---|---|---|
| `PRIMARY KEY` | `customers.customer_id`, `accounts.account_id`, `transactions.transaction_id` | Uniquely identifies each row (not null and unique) |
| `FOREIGN KEY` | `accounts.customer_id`, `transactions.account_id` | Enforces referential integrity across parent/child tables |
| `UNIQUE` | `customers.email` | Prevents duplicate customer emails |
| `NOT NULL` | Required columns on all three tables | Prevents missing values in mandatory fields |
| `CHECK` | `accounts.account_type IN ('SAVINGS', 'CURRENT')`, `accounts.balance >= 0`, `transactions.transaction_type IN ('DEPOSIT', 'WITHDRAWAL')`, `transactions.amount > 0` | Enforces allowed types and numeric rules in PostgreSQL |

---

## 6. Joins: `INNER JOIN` vs `LEFT JOIN`

Full queries are saved in [`queries.sql`](../../apps/day-06-postgresql/queries.sql).

- **`INNER JOIN`** (`customers` ↔ `accounts` on `c.customer_id = a.customer_id`): Returns **only** rows where a matching account exists. Customers with no accounts are excluded.
- **`LEFT JOIN`** (`customers` → `accounts` on `c.customer_id = a.customer_id`): Returns **all** customers, including those with zero accounts. For customers without accounts, account columns (`account_id`, `account_type`, `balance`) are returned as `NULL`.

---

## 7. Aggregations: `GROUP BY`, `COUNT`, `SUM`, and `COALESCE`

- **`GROUP BY`:** Groups rows by key columns (`c.customer_id, c.name` for customer totals, or `t.account_id, t.transaction_type` for transaction totals) so aggregate functions compute one result per group.
- **`COUNT(a.account_id)` vs `COUNT(*)`:** In a `LEFT JOIN`, `COUNT(a.account_id)` ignores `NULL` values and returns `0` for customers without accounts. `COUNT(*)` is used on `day6.transactions` where each grouped row represents an actual transaction.
- **`SUM(column)`:** Adds numeric values within each group (total balance per customer, or total amount per account and transaction type).
- **`COALESCE(SUM(a.balance), 0.00)`:** Replaces a `NULL` sum (for customers with no matching accounts in a `LEFT JOIN`) with `0.00`.

---

## 8. Practical Exercises Completed

Completed manually in pgAdmin 4:

1. Created the `day6` schema and the three relational tables (`customers`, `accounts`, `transactions`) with identity primary keys, foreign keys, `UNIQUE` email, `NOT NULL`, and `CHECK` constraints (`account_type`, `balance`, `transaction_type`, `amount`).
2. Wrote and ran the four SQL queries saved in [`queries.sql`](../../apps/day-06-postgresql/queries.sql):
   - `INNER JOIN` between `customers` and `accounts` on `customer_id`
   - `LEFT JOIN` between `customers` and `accounts` on `customer_id`
   - Customer-wise account count (`COUNT(a.account_id)`) and total balance (`COALESCE(SUM(a.balance), 0.00)`)
   - Transaction totals grouped by `account_id` and `transaction_type`
3. Tested four negative integrity cases saved in [`integrity-tests.sql`](../../apps/day-06-postgresql/integrity-tests.sql).

---

## 9. Integrity Testing Results

> **Note:** These files reflect manual pgAdmin 4 practice and were **not** executed against PostgreSQL by the assistant. Replace or append exact pgAdmin 4 error outputs here if you want raw logs stored.

| # | Negative Test Case | Violated Constraint | PostgreSQL SQLSTATE | Expected Outcome |
|---|---|---|---|---|
| 1 | Duplicate customer email | `UNIQUE` (`uq_customers_email`) | `23505` (`unique_violation`) | Insert rejected; email must be unique |
| 2 | Negative account balance | `CHECK` (`chk_accounts_balance`) | `23514` (`check_violation`) | Insert rejected; `balance >= 0` required |
| 3 | Nonexistent customer ID | `FOREIGN KEY` (`fk_accounts_customer`) | `23503` (`foreign_key_violation`) | Insert rejected; referenced `customer_id` must exist |
| 4 | Zero transaction amount | `CHECK` (`chk_transactions_amount`) | `23514` (`check_violation`) | Insert rejected; `amount > 0` required |

---

## 10. Learning Outcomes

- Understood how to model one-to-many relationships in PostgreSQL using identity primary keys (`customer_id`, `account_id`, `transaction_id`) and foreign keys (`customers` → `accounts` → `transactions`).
- Learned how `UNIQUE`, `NOT NULL`, and `CHECK` constraints enforce data quality directly in PostgreSQL.
- Differentiated between `INNER JOIN` (matched rows only) and `LEFT JOIN` (preserving customers with no accounts).
- Practised combining `LEFT JOIN`, `GROUP BY`, `COUNT(a.account_id)`, `SUM`, and `COALESCE` for customer-level summaries, and grouping transactions by `account_id` and `transaction_type`.
- Confirmed conceptually how negative test cases validate each constraint by rejecting invalid inserts.
