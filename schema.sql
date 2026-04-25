-- =====================================================================
-- Online Store Management System - Table Creation (PostgreSQL / Supabase)
-- =====================================================================

-- Drop tables in reverse dependency order (safe to re-run)
DROP TABLE IF EXISTS Payment     CASCADE;
DROP TABLE IF EXISTS Order_Item  CASCADE;
DROP TABLE IF EXISTS Orders      CASCADE;
DROP TABLE IF EXISTS Product     CASCADE;
DROP TABLE IF EXISTS Customer    CASCADE;
DROP TABLE IF EXISTS Category    CASCADE;

-- ---------------------------------------------------------------------
-- Category: product categories
-- ---------------------------------------------------------------------
CREATE TABLE Category (
    category_id     SERIAL          PRIMARY KEY,
    category_name   VARCHAR(50)     NOT NULL UNIQUE,
    description     VARCHAR(255)
);

-- ---------------------------------------------------------------------
-- Customer: registered shoppers
-- ---------------------------------------------------------------------
CREATE TABLE Customer (
    customer_id     SERIAL          PRIMARY KEY,
    first_name      VARCHAR(50)     NOT NULL,
    last_name       VARCHAR(50)     NOT NULL,
    email           VARCHAR(100)    NOT NULL UNIQUE,
    phone           VARCHAR(20),
    city            VARCHAR(50)     NOT NULL,
    country         VARCHAR(50)     NOT NULL,
    register_date   DATE            NOT NULL
);

-- ---------------------------------------------------------------------
-- Product: items available for sale
-- ---------------------------------------------------------------------
CREATE TABLE Product (
    product_id      SERIAL          PRIMARY KEY,
    product_name    VARCHAR(100)    NOT NULL,
    price           DECIMAL(10,2)   NOT NULL CHECK (price > 0),
    stock_quantity  INT             NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    description     VARCHAR(255),
    category_id     INT             NOT NULL,
    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id) REFERENCES Category(category_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ---------------------------------------------------------------------
-- Orders: customer purchases
-- (table named "Orders" because ORDER is a reserved word in SQL)
-- ---------------------------------------------------------------------
CREATE TABLE Orders (
    order_id        SERIAL          PRIMARY KEY,
    order_date      TIMESTAMP       NOT NULL,
    status          VARCHAR(20)     NOT NULL DEFAULT 'Pending'
                    CHECK (status IN ('Pending','Shipped','Delivered','Cancelled')),
    total_amount    DECIMAL(10,2)   NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    customer_id     INT             NOT NULL,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ---------------------------------------------------------------------
-- Order_Item: line items per order (resolves the M:N between Orders and Product)
-- ---------------------------------------------------------------------
CREATE TABLE Order_Item (
    orderitem_id    SERIAL          PRIMARY KEY,
    quantity        INT             NOT NULL CHECK (quantity > 0),
    unit_price      DECIMAL(10,2)   NOT NULL CHECK (unit_price >= 0),
    order_id        INT             NOT NULL,
    product_id      INT             NOT NULL,
    CONSTRAINT fk_order_item_order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_order_item_product
        FOREIGN KEY (product_id) REFERENCES Product(product_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ---------------------------------------------------------------------
-- Payment: one payment per order (1:1, enforced by UNIQUE on order_id)
-- ---------------------------------------------------------------------
CREATE TABLE Payment (
    payment_id      SERIAL          PRIMARY KEY,
    payment_date    TIMESTAMP       NOT NULL,
    amount          DECIMAL(10,2)   NOT NULL CHECK (amount > 0),
    payment_method  VARCHAR(20)     NOT NULL
                    CHECK (payment_method IN
                        ('Cash','Credit Card','Debit Card','PayPal','Bank Transfer')),
    order_id        INT             NOT NULL UNIQUE,
    CONSTRAINT fk_payment_order
        FOREIGN KEY (order_id) REFERENCES Orders(order_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ---------------------------------------------------------------------
-- Indexes on foreign-key and frequently filtered columns (performance)
-- ---------------------------------------------------------------------
CREATE INDEX idx_product_category ON Product(category_id);
CREATE INDEX idx_orders_customer  ON Orders(customer_id);
CREATE INDEX idx_orders_date      ON Orders(order_date);
CREATE INDEX idx_orderitem_order  ON Order_Item(order_id);
CREATE INDEX idx_orderitem_prod   ON Order_Item(product_id);