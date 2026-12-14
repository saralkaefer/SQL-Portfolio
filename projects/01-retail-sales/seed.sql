INSERT INTO customers (customer_id, customer_name, email, signup_date, region, acquisition_channel) VALUES
(1, 'Ava Martin', 'ava@example.com', '2024-01-08', 'North', 'Organic'),
(2, 'Leo Wilson', 'leo@example.com', '2024-01-19', 'South', 'Paid'),
(3, 'Mia Chen', 'mia@example.com', '2024-02-03', 'West', 'Referral'),
(4, 'Noah Brown', 'noah@example.com', '2024-02-16', 'East', 'Social'),
(5, 'Sofia Garcia', 'sofia@example.com', '2024-03-05', 'North', 'Organic'),
(6, 'Ethan Davis', 'ethan@example.com', '2024-03-18', 'West', 'Paid'),
(7, 'Isla Taylor', 'isla@example.com', '2024-04-02', 'South', 'Referral');

INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(101, 'Everyday Backpack', 'Accessories', 49.99),
(102, 'Wireless Mouse', 'Electronics', 29.99),
(103, 'Mechanical Keyboard', 'Electronics', 89.99),
(104, 'Water Bottle', 'Accessories', 19.99),
(105, 'Desk Lamp', 'Home Office', 39.99),
(106, 'Notebook Set', 'Office', 14.99),
(107, 'USB-C Hub', 'Electronics', 59.99);

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(1001, 1, '2024-01-12', 'Completed'),
(1002, 2, '2024-01-18', 'Completed'),
(1003, 3, '2024-02-05', 'Completed'),
(1004, 1, '2024-02-14', 'Completed'),
(1005, 4, '2024-02-22', 'Cancelled'),
(1006, 5, '2024-03-02', 'Completed'),
(1007, 2, '2024-03-11', 'Completed'),
(1008, 6, '2024-03-25', 'Completed'),
(1009, 3, '2024-04-07', 'Completed'),
(1010, 7, '2024-04-12', 'Completed'),
(1011, 5, '2024-04-20', 'Completed'),
(1012, 1, '2024-05-03', 'Processing'),
(1013, 4, '2024-05-14', 'Completed');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, discount_pct) VALUES
(1, 1001, 101, 1, 0.00),
(2, 1001, 104, 2, 0.10),
(3, 1002, 102, 1, 0.00),
(4, 1003, 103, 1, 0.05),
(5, 1004, 105, 1, 0.00),
(6, 1004, 106, 3, 0.10),
(7, 1005, 101, 1, 0.00),
(8, 1006, 107, 1, 0.10),
(9, 1007, 102, 2, 0.05),
(10, 1007, 104, 1, 0.00),
(11, 1008, 103, 1, 0.15),
(12, 1009, 101, 1, 0.10),
(13, 1009, 106, 2, 0.00),
(14, 1010, 105, 2, 0.10),
(15, 1011, 107, 1, 0.00),
(16, 1011, 104, 3, 0.10),
(17, 1012, 102, 1, 0.00),
(18, 1013, 103, 1, 0.10),
(19, 1013, 106, 1, 0.00);
