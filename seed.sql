-- =====================================================================
-- Online Store Management System - Sample Data (PostgreSQL / Supabase)
-- =====================================================================
-- Run this AFTER schema.sql. Execute one section at a time in Supabase
-- SQL Editor and verify results before moving to the next.
-- Explicit IDs are used so Foreign Keys stay stable across re-runs.
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1. Category (20 rows)
-- ---------------------------------------------------------------------
INSERT INTO Category (category_id, category_name, description) VALUES
(1,  'Electronics',    'Phones, laptops, tablets and accessories'),
(2,  'Clothing',       'Men and women apparel for all seasons'),
(3,  'Books',          'Printed books in Arabic, Kurdish, and English'),
(4,  'Home & Kitchen', 'Household items and kitchen appliances'),
(5,  'Sports',         'Sporting goods and fitness equipment'),
(6,  'Toys',           'Toys and games for children of all ages'),
(7,  'Beauty',         'Cosmetics and personal care products'),
(8,  'Groceries',      'Food, beverages and pantry essentials'),
(9,  'Stationery',     'Pens, notebooks and office supplies'),
(10, 'Health',         'Vitamins, supplements and health products'),
(11, 'Pet Supplies',   'Food and accessories for pets'),
(12, 'Automotive',     'Car accessories, oils and tools'),
(13, 'Garden',         'Plants, seeds and outdoor supplies'),
(14, 'Music',          'Musical instruments and audio gear'),
(15, 'Baby',           'Baby care, clothing and accessories'),
(16, 'Jewelry',        'Gold, silver and fashion jewelry'),
(17, 'Shoes',          'Footwear for men, women and kids'),
(18, 'Furniture',      'Home and office furniture'),
(19, 'Appliances',     'Large appliances for home use'),
(20, 'Traditional',    'Kurdish and Iraqi traditional products');


-- ---------------------------------------------------------------------
-- 2. Customer (25 rows)
-- ---------------------------------------------------------------------
INSERT INTO Customer (customer_id, first_name, last_name, email, phone, city, country, register_date) VALUES
(1,  'Motaz',    'Ali',       'motaz.ali@example.com',      '+9647501234567', 'Duhok',         'Iraq', '2024-02-10'),
(2,  'Heveen',   'Ahmed',     'heveen.ahmed@example.com',   '+9647512345678', 'Erbil',         'Iraq', '2024-03-05'),
(3,  'Aiyhmi',   'Khalid',    'aiyhmi.khalid@example.com',  '+9647523456789', 'Sulaymaniyah',  'Iraq', '2024-03-22'),
(4,  'Sara',     'Yousef',    'sara.yousef@example.com',    '+9647534567890', 'Baghdad',       'Iraq', '2024-04-14'),
(5,  'Omar',     'Hassan',    'omar.hassan@example.com',    '+9647545678901', 'Mosul',         'Iraq', '2024-05-02'),
(6,  'Layla',    'Ibrahim',   'layla.ibrahim@example.com',  '+9647556789012', 'Basra',         'Iraq', '2024-05-19'),
(7,  'Karwan',   'Rashid',    'karwan.rashid@example.com',  '+9647567890123', 'Kirkuk',        'Iraq', '2024-06-07'),
(8,  'Dilan',    'Majid',     'dilan.majid@example.com',    '+9647578901234', 'Erbil',         'Iraq', '2024-06-25'),
(9,  'Ranya',    'Saeed',     'ranya.saeed@example.com',    '+9647589012345', 'Duhok',         'Iraq', '2024-07-11'),
(10, 'Hazhar',   'Mustafa',   'hazhar.mustafa@example.com', '+9647590123456', 'Sulaymaniyah',  'Iraq', '2024-07-30'),
(11, 'Noor',     'Abdullah',  'noor.abdullah@example.com',  '+9647601234567', 'Baghdad',       'Iraq', '2024-08-16'),
(12, 'Zaid',     'Jamal',     'zaid.jamal@example.com',     '+9647612345678', 'Mosul',         'Iraq', '2024-09-03'),
(13, 'Berivan',  'Tahir',     'berivan.tahir@example.com',  '+9647623456789', 'Erbil',         'Iraq', '2024-09-21'),
(14, 'Shilan',   'Nawzad',    'shilan.nawzad@example.com',  '+9647634567890', 'Duhok',         'Iraq', '2024-10-08'),
(15, 'Ayub',     'Karim',     'ayub.karim@example.com',     '+9647645678901', 'Basra',         'Iraq', '2024-10-27'),
(16, 'Mariam',   'Fadhil',    'mariam.fadhil@example.com',  '+9647656789012', 'Baghdad',       'Iraq', '2024-11-13'),
(17, 'Hemn',     'Salih',     'hemn.salih@example.com',     '+9647667890123', 'Sulaymaniyah',  'Iraq', '2024-12-01'),
(18, 'Lanya',    'Omer',      'lanya.omer@example.com',     '+9647678901234', 'Kirkuk',        'Iraq', '2024-12-18'),
(19, 'Bahoz',    'Azad',      'bahoz.azad@example.com',     '+9647689012345', 'Duhok',         'Iraq', '2025-01-09'),
(20, 'Rozh',     'Sherzad',   'rozh.sherzad@example.com',   '+9647690123456', 'Erbil',         'Iraq', '2025-01-28'),
(21, 'Yousif',   'Najim',     'yousif.najim@example.com',   '+9647701234567', 'Baghdad',       'Iraq', '2025-02-15'),
(22, 'Nian',     'Hogir',     'nian.hogir@example.com',     '+9647712345678', 'Sulaymaniyah',  'Iraq', '2025-03-04'),
(23, 'Kamal',    'Barzan',    'kamal.barzan@example.com',   '+9647723456789', 'Mosul',         'Iraq', '2025-03-23'),
(24, 'Shayan',   'Idris',     'shayan.idris@example.com',   '+9647734567890', 'Erbil',         'Iraq', '2025-04-11'),
(25, 'Avin',     'Diyar',     'avin.diyar@example.com',     '+9647745678901', 'Duhok',         'Iraq', '2025-05-06');


-- ---------------------------------------------------------------------
-- 3. Product (30 rows)
-- ---------------------------------------------------------------------
INSERT INTO Product (product_id, product_name, price, stock_quantity, description, category_id) VALUES
(1,  'iPhone 15 Pro',              1299.99, 25,  'Apple flagship smartphone, 256GB',              1),
(2,  'Samsung Galaxy S24',         999.00,  30,  'Android flagship with AI features',              1),
(3,  'MacBook Air M3',             1399.00, 12,  '13-inch laptop with Apple Silicon',              1),
(4,  'Sony WH-1000XM5 Headphones', 349.99,  40,  'Noise cancelling wireless headphones',           1),
(5,  'Mens Cotton Shirt',          24.50,   120, 'Classic fit cotton shirt, various colors',       2),
(6,  'Womens Wool Coat',           89.90,   45,  'Warm winter coat, long cut',                     2),
(7,  'Kurdish History Book',       18.00,   60,  'History of Kurdistan in English',                3),
(8,  'Arabic Novel Collection',    35.75,   50,  'Set of 3 modern Arabic novels',                  3),
(9,  'Stainless Steel Cookware',   149.99,  20,  '10-piece kitchen cookware set',                  4),
(10, 'Electric Kettle 1.7L',       29.99,   70,  'Fast boil stainless steel kettle',               4),
(11, 'Football size 5',            22.00,   80,  'Official match ball for outdoor play',           5),
(12, 'Yoga Mat Premium',           19.50,   65,  'Non-slip 6mm thick yoga mat',                    5),
(13, 'LEGO Classic Bricks Set',    39.99,   55,  '500 piece creative building set',                6),
(14, 'Wooden Chess Board',         27.00,   35,  'Handcrafted wooden chess set',                   6),
(15, 'Moisturizing Face Cream',    14.99,   100, 'Daily moisturizer with vitamin E',               7),
(16, 'Olive Oil 1L Cold Pressed',  12.50,   150, 'Extra virgin olive oil, local farm',             8),
(17, 'A4 Notebook Pack of 5',      8.75,    200, 'College ruled spiral notebooks',                 9),
(18, 'Multivitamin Tablets',       17.25,   90,  '60-day supply of daily multivitamins',          10),
(19, 'Dog Food 15kg',              42.00,   30,  'Premium dry food for adult dogs',               11),
(20, 'Car Engine Oil 5L',          38.50,   45,  'Synthetic 5W-30 motor oil',                     12),
(21, 'Rose Plant potted',          9.99,    40,  'Fresh potted rose plant for garden',            13),
(22, 'Acoustic Guitar',            179.00,  15,  '6-string acoustic guitar with case',            14),
(23, 'Baby Stroller',              129.99,  22,  'Lightweight foldable baby stroller',            15),
(24, 'Gold Necklace 18K',          450.00,  10,  '18 karat gold chain necklace',                  16),
(25, 'Leather Dress Shoes',        79.99,   50,  'Mens formal leather shoes, black',              17),
(26, 'Office Chair Ergonomic',     199.00,  18,  'Adjustable mesh office chair',                  18),
(27, 'Washing Machine 8kg',        499.00,  8,   'Front load washer with steam cleaning',         19),
(28, 'Kurdish Traditional Dress',  120.00,  15,  'Handmade traditional Kurdish dress',            20),
(29, 'Bluetooth Speaker',          59.99,   60,  'Portable waterproof bluetooth speaker',          1),
(30, 'Running Shoes',              69.99,   55,  'Lightweight running shoes for men',             17);


-- ---------------------------------------------------------------------
-- 4. Orders (30 rows)
-- total_amount is the exact sum of the matching Order_Item rows below.
-- Status mix: 10 Delivered, 10 Shipped, 5 Pending, 5 Cancelled.
-- ---------------------------------------------------------------------
-- Order math reference (qty * unit_price):
--  1: 1*1299.99 + 2*24.50           = 1299.99 + 49.00  = 1348.99
--  2: 2*24.50  + 1*29.99 + 4*8.75   = 49.00 + 29.99 + 35.00 = 113.99
--  3: 1*1399.00                     = 1399.00
--  4: 2*12.50  + 3*8.75 + 1*14.99   = 25.00 + 26.25 + 14.99 = 66.24
--  5: 1*349.99                      = 349.99
--  6: 1*149.99                      = 149.99
--  7: 1*14.99  + 2*8.75 + 2*12.50   = 14.99 + 17.50 + 25.00 = 57.49
--  8: 1*39.99                       = 39.99
--  9: 1*450.00                      = 450.00
-- 10: 1*199.00                      = 199.00
-- 11: 1*999.00                      = 999.00
-- 12: 1*129.99                      = 129.99
-- 13: 1*179.00                      = 179.00
-- 14: 1*42.00                       = 42.00
-- 15: 1*79.99                       = 79.99
-- 16: 1*120.00                      = 120.00
-- 17: 1*499.00                      = 499.00
-- 18: 1*69.99                       = 69.99
-- 19: 1*17.25  + 1*19.50 + 1*9.99   = 46.74
-- 20: 1*59.99  + 1*22.00 + 1*19.50  = 101.49
-- 21: 1*1299.99                     = 1299.99
-- 22: 1*59.99                       = 59.99
-- 23: 1*27.00                       = 27.00
-- 24: 1*38.50                       = 38.50
-- 25: 1*22.00                       = 22.00
-- 26: 1*1399.00                     = 1399.00
-- 27: 1*89.90                       = 89.90
-- 28: 1*149.99                      = 149.99
-- 29: 1*17.25                       = 17.25
-- 30: 1*69.99                       = 69.99
INSERT INTO Orders (order_id, order_date, status, total_amount, customer_id) VALUES
(1,  '2024-03-15 10:24:00', 'Delivered', 1348.99, 1),
(2,  '2024-04-02 14:10:00', 'Delivered', 113.99,  2),
(3,  '2024-04-18 09:45:00', 'Delivered', 1399.00, 3),
(4,  '2024-05-20 16:30:00', 'Delivered', 66.24,   4),
(5,  '2024-06-10 11:05:00', 'Delivered', 349.99,  5),
(6,  '2024-07-08 13:22:00', 'Delivered', 149.99,  6),
(7,  '2024-07-25 15:40:00', 'Delivered', 57.49,   7),
(8,  '2024-08-14 12:15:00', 'Delivered', 39.99,   8),
(9,  '2024-09-06 10:00:00', 'Delivered', 450.00,  9),
(10, '2024-09-22 17:30:00', 'Delivered', 199.00,  10),
(11, '2024-10-10 09:18:00', 'Shipped',   999.00,  11),
(12, '2024-10-28 14:55:00', 'Shipped',   129.99,  12),
(13, '2024-11-12 11:40:00', 'Shipped',   179.00,  13),
(14, '2024-11-29 16:05:00', 'Shipped',   42.00,   14),
(15, '2024-12-15 10:30:00', 'Shipped',   79.99,   15),
(16, '2025-01-08 13:47:00', 'Shipped',   120.00,  16),
(17, '2025-01-24 15:10:00', 'Shipped',   499.00,  17),
(18, '2025-02-11 09:35:00', 'Shipped',   69.99,   18),
(19, '2025-02-27 12:50:00', 'Shipped',   46.74,   19),
(20, '2025-03-14 14:20:00', 'Shipped',   101.49,  20),
(21, '2025-03-29 10:15:00', 'Pending',   1299.99, 21),
(22, '2025-04-12 16:45:00', 'Pending',   59.99,   22),
(23, '2025-04-28 11:30:00', 'Pending',   27.00,   23),
(24, '2025-05-15 13:00:00', 'Pending',   38.50,   24),
(25, '2025-05-30 09:25:00', 'Pending',   22.00,   25),
(26, '2025-06-10 15:50:00', 'Cancelled', 1399.00, 1),
(27, '2025-06-24 10:40:00', 'Cancelled', 89.90,   2),
(28, '2025-07-09 14:15:00', 'Cancelled', 149.99,  3),
(29, '2025-07-22 11:20:00', 'Cancelled', 17.25,   4),
(30, '2025-08-05 16:00:00', 'Cancelled', 69.99,   5);


-- ---------------------------------------------------------------------
-- 5. Order_Item (41 rows)
-- Each item: quantity * unit_price contributes to its order's total_amount.
-- ---------------------------------------------------------------------
INSERT INTO Order_Item (orderitem_id, quantity, unit_price, order_id, product_id) VALUES
-- Order 1 (total 1348.99)
(1,  1, 1299.99, 1,  1),
(2,  2, 24.50,   1,  5),
-- Order 2 (total 113.99)
(3,  2, 24.50,   2,  5),
(4,  1, 29.99,   2,  10),
(5,  4, 8.75,    2,  17),
-- Order 3 (total 1399.00)
(6,  1, 1399.00, 3,  3),
-- Order 4 (total 66.24)
(7,  2, 12.50,   4,  16),
(8,  3, 8.75,    4,  17),
(9,  1, 14.99,   4,  15),
-- Order 5 (total 349.99)
(10, 1, 349.99,  5,  4),
-- Order 6 (total 149.99)
(11, 1, 149.99,  6,  9),
-- Order 7 (total 57.49)
(12, 1, 14.99,   7,  15),
(13, 2, 8.75,    7,  17),
(14, 2, 12.50,   7,  16),
-- Order 8 (total 39.99)
(15, 1, 39.99,   8,  13),
-- Order 9 (total 450.00)
(16, 1, 450.00,  9,  24),
-- Order 10 (total 199.00)
(17, 1, 199.00,  10, 26),
-- Order 11 (total 999.00)
(18, 1, 999.00,  11, 2),
-- Order 12 (total 129.99)
(19, 1, 129.99,  12, 23),
-- Order 13 (total 179.00)
(20, 1, 179.00,  13, 22),
-- Order 14 (total 42.00)
(21, 1, 42.00,   14, 19),
-- Order 15 (total 79.99)
(22, 1, 79.99,   15, 25),
-- Order 16 (total 120.00)
(23, 1, 120.00,  16, 28),
-- Order 17 (total 499.00)
(24, 1, 499.00,  17, 27),
-- Order 18 (total 69.99)
(25, 1, 69.99,   18, 30),
-- Order 19 (total 46.74)
(26, 1, 17.25,   19, 18),
(27, 1, 19.50,   19, 12),
(28, 1, 9.99,    19, 21),
-- Order 20 (total 101.49)
(29, 1, 59.99,   20, 29),
(30, 1, 22.00,   20, 11),
(31, 1, 19.50,   20, 12),
-- Order 21 (total 1299.99) - Pending
(32, 1, 1299.99, 21, 1),
-- Order 22 (total 59.99) - Pending
(33, 1, 59.99,   22, 29),
-- Order 23 (total 27.00) - Pending
(34, 1, 27.00,   23, 14),
-- Order 24 (total 38.50) - Pending
(35, 1, 38.50,   24, 20),
-- Order 25 (total 22.00) - Pending
(36, 1, 22.00,   25, 11),
-- Order 26 (total 1399.00) - Cancelled
(37, 1, 1399.00, 26, 3),
-- Order 27 (total 89.90) - Cancelled
(38, 1, 89.90,   27, 6),
-- Order 28 (total 149.99) - Cancelled
(39, 1, 149.99,  28, 9),
-- Order 29 (total 17.25) - Cancelled
(40, 1, 17.25,   29, 18),
-- Order 30 (total 69.99) - Cancelled
(41, 1, 69.99,   30, 30);


-- ---------------------------------------------------------------------
-- 6. Payment (20 rows)
-- Only Delivered (orders 1-10) and Shipped (orders 11-20) have payments.
-- payment_date is shortly after order_date. amount = Orders.total_amount.
-- ---------------------------------------------------------------------
INSERT INTO Payment (payment_id, payment_date, amount, payment_method, order_id) VALUES
(1,  '2024-03-15 10:26:00', 1348.99, 'Credit Card',    1),
(2,  '2024-04-02 14:12:00', 113.99,  'Cash',           2),
(3,  '2024-04-19 11:00:00', 1399.00, 'Bank Transfer',  3),
(4,  '2024-05-20 16:45:00', 66.24,   'Debit Card',     4),
(5,  '2024-06-10 11:07:00', 349.99,  'Credit Card',    5),
(6,  '2024-07-09 09:30:00', 149.99,  'PayPal',         6),
(7,  '2024-07-25 15:42:00', 57.49,   'Cash',           7),
(8,  '2024-08-14 12:18:00', 39.99,   'Credit Card',    8),
(9,  '2024-09-06 10:10:00', 450.00,  'Bank Transfer',  9),
(10, '2024-09-22 17:35:00', 199.00,  'Debit Card',     10),
(11, '2024-10-10 09:22:00', 999.00,  'Credit Card',    11),
(12, '2024-10-28 15:00:00', 129.99,  'PayPal',         12),
(13, '2024-11-12 11:45:00', 179.00,  'Cash',           13),
(14, '2024-11-29 16:10:00', 42.00,   'Debit Card',     14),
(15, '2024-12-15 10:35:00', 79.99,   'Credit Card',    15),
(16, '2025-01-08 13:50:00', 120.00,  'Bank Transfer',  16),
(17, '2025-01-24 15:15:00', 499.00,  'Credit Card',    17),
(18, '2025-02-11 09:40:00', 69.99,   'PayPal',         18),
(19, '2025-02-27 12:55:00', 46.74,   'Cash',           19),
(20, '2025-03-14 14:25:00', 101.49,  'Debit Card',     20);


-- ---------------------------------------------------------------------
-- Sync SERIAL sequences with the explicit IDs we just inserted.
-- We provided IDs manually (1..N) for every row above, so PostgreSQL's
-- internal counters were never advanced. Without this step, the next
-- INSERT that omits the id would get id = 1 from the counter, collide
-- with an existing row, and fail the PRIMARY KEY constraint.
-- These setval calls fast-forward each counter to MAX(id), so the
-- next auto-generated id will be MAX(id) + 1 as expected.
-- ---------------------------------------------------------------------
SELECT setval('category_category_id_seq',    (SELECT MAX(category_id)  FROM Category));
SELECT setval('customer_customer_id_seq',    (SELECT MAX(customer_id)  FROM Customer));
SELECT setval('product_product_id_seq',      (SELECT MAX(product_id)   FROM Product));
SELECT setval('orders_order_id_seq',         (SELECT MAX(order_id)     FROM Orders));
SELECT setval('order_item_orderitem_id_seq', (SELECT MAX(orderitem_id) FROM Order_Item));
SELECT setval('payment_payment_id_seq',      (SELECT MAX(payment_id)   FROM Payment));
