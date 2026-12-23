USE EcommerceDB;
GO

INSERT INTO customers (customer_id, full_name, city, signup_date) VALUES
(1, 'Ananya Rao', 'Bengaluru', '2026-01-12'),
(2, 'Rohan Verma', 'Hyderabad', '2026-02-03'),
(3, 'Meera Nair', 'Chennai', '2026-02-18'),
(4, 'Karthik Reddy', 'Pune', '2026-03-05');

INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(101, 'Wireless Noise-Canceling Headphones', 'Electronics', 4999.00),
(102, 'Mechanical Keyboard', 'Electronics', 3299.00),
(103, 'Stainless Steel Water Bottle', 'Home', 799.00),
(104, 'Running Shoes', 'Footwear', 2599.00);

INSERT INTO orders (order_id, customer_id, order_date, order_status) VALUES
(1001, 1, '2026-04-02 10:15:00', 'Delivered'),
(1002, 2, '2026-04-05 14:30:00', 'Delivered'),
(1003, 1, '2026-04-11 09:45:00', 'Cancelled'),
(1004, 3, '2026-04-15 18:20:00', 'Delivered'),
(1005, 4, '2026-04-19 12:05:00', 'Pending');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, item_price) VALUES
(1, 1001, 101, 1, 4999.00),
(2, 1001, 103, 2, 799.00),
(3, 1002, 102, 1, 3299.00),
(4, 1003, 104, 1, 2599.00),
(5, 1004, 103, 1, 799.00),
(6, 1004, 104, 1, 2599.00),
(7, 1005, 101, 1, 4999.00);

INSERT INTO payments (payment_id, order_id, payment_method, amount_paid, payment_status) VALUES
(501, 1001, 'UPI', 6597.00, 'Paid'),
(502, 1002, 'Credit Card', 3299.00, 'Paid'),
(503, 1003, 'UPI', 2599.00, 'Refunded'),
(504, 1004, 'Debit Card', 3398.00, 'Paid'),
(505, 1005, 'UPI', 4999.00, 'Pending');