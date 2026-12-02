-- 1. Create the Raw Transactions Table
CREATE TABLE raw_transactions (
    transaction_id INT PRIMARY KEY,
    account_id VARCHAR(20),
    account_holder VARCHAR(100),
    transaction_time TIMESTAMP,
    merchant_category VARCHAR(50),
    location VARCHAR(50),
    amount DECIMAL(10, 2)
);

-- 2. Insert Sample Banking Transactions (with deliberate fraud patterns)
INSERT INTO raw_transactions
(transaction_id, account_id, account_holder, transaction_time, merchant_category, location, amount)
VALUES
(5001, 'ACC-101', 'Chidi Okafor', '2026-04-01 09:15:00', 'Groceries', 'Lagos', 45.00),
(5002, 'ACC-101', 'Chidi Okafor', '2026-04-03 14:20:00', 'Fuel', 'Lagos', 60.00),
(5003, 'ACC-101', 'Chidi Okafor', '2026-04-05 02:10:00', 'Luxury Electronics', 'London', 4800.00),
(5004, 'ACC-102', 'Amina Bello', '2026-04-02 11:00:00', 'Dining', 'Abuja', 35.00),
(5005, 'ACC-102', 'Amina Bello', '2026-04-04 16:45:00', 'Retail', 'Abuja', 120.00),
(5006, 'ACC-102', 'Amina Bello', '2026-04-06 10:05:00', 'Online Transfer', 'Abuja', 950.00),
(5007, 'ACC-102', 'Amina Bello', '2026-04-06 10:08:00', 'Online Transfer', 'Abuja', 980.00),
(5008, 'ACC-102', 'Amina Bello', '2026-04-06 10:11:00', 'Online Transfer', 'Abuja', 990.00),
(5009, 'ACC-103', 'Tunde Bakare', '2026-04-01 13:30:00', 'Utilities', 'Kaduna', 80.00),
(5010, 'ACC-103', 'Tunde Bakare', '2026-04-05 18:10:00', 'Groceries', 'Kaduna', 95.00),
(5011, 'ACC-104', 'Ngozi Eze', '2026-04-02 08:50:00', 'Pharmacy', 'Port Harcourt', 25.00),
(5012, 'ACC-104', 'Ngozi Eze', '2026-04-07 23:45:00', 'Crypto Exchange', 'Unknown', 3200.00);
