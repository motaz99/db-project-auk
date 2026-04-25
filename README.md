# Online Store Management System

A relational database project for **Database Systems I** at the **American University of Kurdistan (AUK)**, taught by **Dr. Shamal AL-Dohuki**. The project takes a real-world online store from conceptual design through logical and physical design, ending with a working PostgreSQL database hosted on Supabase, sample data, and ten example query tasks.

## Team

- **Motaz Ali**
- **Heveen Ahmed**
- **Aiyhmi Khalid**

## Tech Stack

- **Database:** PostgreSQL 15 (hosted on **Supabase**)
- **Schema designer:** [draw.io](https://app.diagrams.net/) for the ER diagrams
- **Sample data:** Iraq / Kurdistan-themed (cities, names, +964 phones)
- **Version control:** Git + GitHub

## Repository Layout

| File | Purpose |
|---|---|
| `schema.sql` | DDL — drops and recreates all 6 tables, constraints, and indexes |
| `seed.sql` | DML — inserts sample data into all 6 tables and syncs the SERIAL sequences |
| `queries.sql` | The 10 task queries required by the assignment |
| `README.md` | This file |

## How to Run

1. Open the **Supabase SQL Editor** for your project.
2. Paste the contents of **`schema.sql`** and run it. This drops any existing tables and recreates them from scratch.
3. Paste the contents of **`seed.sql`** and run it. This loads sample data and fixes the auto-increment counters.
4. Open **`queries.sql`** and run each task one section at a time to see the output.

> Tasks 7, 8, and 9 are wrapped in `BEGIN ... ROLLBACK` so the INSERT / UPDATE / DELETE results are visible in the output but the data is **not** permanently changed.

## Problem Description

The system models a small online store. Customers register with their contact details, browse a catalogue of products organised by category, and place orders. Each order is made up of one or more line items (a quantity of a product at a recorded unit price). When the customer pays, a payment record is created and linked one-to-one to the order. Orders move through four statuses — *Pending*, *Shipped*, *Delivered*, *Cancelled* — and only Shipped/Delivered orders have an associated payment.

The database needs to answer questions like:
- How much revenue did each category generate this year?
- Which customers are repeat buyers?
- What are the best-selling products?
- Which orders have not been paid yet?

## Conceptual Design — Entities

| # | Entity | Purpose |
|---|---|---|
| 1 | **Customer** | Registered shoppers |
| 2 | **Category** | Top-level grouping for products |
| 3 | **Product** | Items available for sale |
| 4 | **Orders** | Customer purchases (named `Orders` because `ORDER` is a reserved word in SQL) |
| 5 | **Order_Item** | Line items per order, resolves the M:N between Orders and Product |
| 6 | **Payment** | One payment per order (1:1) |

### Relationships

| Relationship | Cardinality | Notes |
|---|---|---|
| Customer **places** Order | 1 : N | A customer may have many orders; an order belongs to one customer |
| Order **contains** Order_Item | 1 : N | An order has at least one line item |
| Product **appears in** Order_Item | 1 : N | A product can be in many line items |
| Category **classifies** Product | 1 : N | A product belongs to one category |
| Order **paid by** Payment | 1 : 1 | Enforced by a `UNIQUE` constraint on `Payment.order_id` |

## Logical Design — Schema

Below is the relational schema. Primary keys are **bold**, foreign keys are *italic*.

### Category
| Column | Type |
|---|---|
| **category_id** | SERIAL |
| category_name | VARCHAR(50) UNIQUE |
| description | VARCHAR(255) |

### Customer
| Column | Type |
|---|---|
| **customer_id** | SERIAL |
| first_name | VARCHAR(50) |
| last_name | VARCHAR(50) |
| email | VARCHAR(100) UNIQUE |
| phone | VARCHAR(20) |
| city | VARCHAR(50) |
| country | VARCHAR(50) |
| register_date | DATE |

### Product
| Column | Type |
|---|---|
| **product_id** | SERIAL |
| product_name | VARCHAR(100) |
| price | DECIMAL(10,2) > 0 |
| stock_quantity | INT >= 0 |
| description | VARCHAR(255) |
| *category_id* | INT → Category |

### Orders
| Column | Type |
|---|---|
| **order_id** | SERIAL |
| order_date | TIMESTAMP |
| status | VARCHAR(20) ∈ {Pending, Shipped, Delivered, Cancelled} |
| total_amount | DECIMAL(10,2) >= 0 |
| *customer_id* | INT → Customer |

### Order_Item
| Column | Type |
|---|---|
| **orderitem_id** | SERIAL |
| quantity | INT > 0 |
| unit_price | DECIMAL(10,2) >= 0 |
| *order_id* | INT → Orders (ON DELETE CASCADE) |
| *product_id* | INT → Product |

### Payment
| Column | Type |
|---|---|
| **payment_id** | SERIAL |
| payment_date | TIMESTAMP |
| amount | DECIMAL(10,2) > 0 |
| payment_method | VARCHAR(20) ∈ {Cash, Credit Card, Debit Card, PayPal, Bank Transfer} |
| *order_id* | INT → Orders, **UNIQUE** (ON DELETE CASCADE) |

### Functional Dependencies

| Table | Functional Dependency |
|---|---|
| Category | category_id → category_name, description |
| Customer | customer_id → first_name, last_name, email, phone, city, country, register_date |
| Customer | email → customer_id (email is also unique) |
| Product | product_id → product_name, price, stock_quantity, description, category_id |
| Orders | order_id → order_date, status, total_amount, customer_id |
| Order_Item | orderitem_id → quantity, unit_price, order_id, product_id |
| Payment | payment_id → payment_date, amount, payment_method, order_id |
| Payment | order_id → payment_id (1:1 enforced by UNIQUE) |

All tables are in **3NF** — every non-key attribute depends on the primary key, the whole key, and nothing but the key.

## Physical Design — Constraints & Indexes

Beyond what the diagram shows, the SQL adds:

- `CHECK` constraints on `Product.price`, `Product.stock_quantity`, `Order_Item.quantity`, `Order_Item.unit_price`, `Orders.status`, `Orders.total_amount`, `Payment.amount`, `Payment.payment_method`
- `UNIQUE` constraints on `Category.category_name`, `Customer.email`, `Payment.order_id`
- `NOT NULL` on every required attribute
- `DEFAULT` values on `Orders.status` (`'Pending'`), `Orders.total_amount` (`0`), `Product.stock_quantity` (`0`)
- Foreign-key actions: `ON DELETE CASCADE` for Order_Item → Orders and Payment → Orders, `ON DELETE RESTRICT` everywhere else, `ON UPDATE CASCADE` everywhere
- Performance indexes on every foreign key column plus `Orders.order_date`

## Sample Data

| Table | Row count |
|---|---|
| Category | 20 |
| Customer | 25 |
| Product | 30 |
| Orders | 30 |
| Order_Item | 41 |
| Payment | 20 |

The sample data is internally consistent: every `Orders.total_amount` equals the exact sum of its `Order_Item` rows; every `Payment.amount` matches its order total; order dates always fall on or after the customer's registration date; only Shipped and Delivered orders have a Payment record. The status mix is **10 Delivered / 10 Shipped / 5 Pending / 5 Cancelled**.

## The 10 Tasks

| # | Task | SQL features demonstrated |
|---|---|---|
| 1 | List delivered orders with customer name and city | `INNER JOIN`, `WHERE`, string concatenation |
| 2 | Total revenue per category (excluding cancelled orders) | 4-table JOIN, `GROUP BY`, `SUM`, `COUNT(DISTINCT …)` |
| 3 | Customers who placed more than one order | `GROUP BY` + **`HAVING`** |
| 4 | Store-wide statistics in one row | `COUNT`, `AVG`, `MIN`, `MAX`, `SUM`, scalar subqueries |
| 5 | Top 5 best-selling products by units sold | `GROUP BY`, `ORDER BY`, `LIMIT` |
| 6 | Orders without a payment record (anti-join) | **`LEFT JOIN` + `IS NULL`** |
| 7 | Register a new customer and their first order | `INSERT … RETURNING`, transaction |
| 8 | Mark a Shipped order as Delivered | `UPDATE`, before/after compare |
| 9 | Delete a cancelled order, cascade to its line items | `DELETE`, `ON DELETE CASCADE` |
| 10 | Customer order summary view | **`CREATE OR REPLACE VIEW`**, `LEFT JOIN`, `COALESCE` |

Full SQL for each task is in [`queries.sql`](queries.sql).

## Course Information

| | |
|---|---|
| **Course** | Database Systems I |
| **Instructor** | Dr. Shamal AL-Dohuki |
| **Institution** | American University of Kurdistan (AUK) |
| **Term** | Spring 2026 |
| **Project** | Group project (replaces the midterm) |
