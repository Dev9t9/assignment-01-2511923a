CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    year INT NOT NULL,
    month INT NOT NULL,
    day INT NOT NULL
);

CREATE TABLE dim_store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL,
    store_city VARCHAR(50) NOT NULL
);

CREATE TABLE dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL
);

CREATE TABLE fact_sales (
    transaction_id VARCHAR(20) PRIMARY KEY,
    date_id INT NOT NULL,
    store_id INT NOT NULL,
    product_id INT NOT NULL,
    customer_id VARCHAR(20) NOT NULL,
    units_sold INT NOT NULL,
    total_revenue NUMERIC(15, 2) NOT NULL,
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

-- Note: The data below has been transformed and cleaned from intentional raw issues.
-- 1. Inconsistent date formats -> YYYY-MM-DD
-- 2. NULL store_city -> Imputed from store_name
-- 3. Inconsistent category casing/naming -> Title Case ("Electronics", "Grocery", "Clothing")

-- Insert into Dimension Tables

INSERT INTO dim_date (date_id, full_date, year, month, day) VALUES
(20230829, '2023-08-29', 2023, 8, 29),
(20231212, '2023-12-12', 2023, 12, 12),
(20230205, '2023-02-05', 2023, 2, 5),
(20230220, '2023-02-20', 2023, 2, 20),
(20230809, '2023-08-09', 2023, 8, 9),
(20231208, '2023-12-08', 2023, 12, 8),
(20230604, '2023-06-04', 2023, 6, 4),
(20231029, '2023-10-29', 2023, 10, 29),
(20230308, '2023-03-08', 2023, 3, 8),
(20230912, '2023-09-12', 2023, 9, 12);

INSERT INTO dim_store (store_id, store_name, store_city) VALUES
(1, 'Chennai Anna', 'Chennai'),
(2, 'Delhi South', 'Delhi'),
(3, 'Bangalore MG', 'Bangalore'),
(4, 'Pune FC Road', 'Pune'),
(5, 'Mumbai Central', 'Mumbai');

INSERT INTO dim_product (product_id, product_name, category, unit_price) VALUES
(101, 'Speaker', 'Electronics', 49262.78),
(102, 'Tablet', 'Electronics', 23226.12),
(103, 'Phone', 'Electronics', 48703.39),
(104, 'Atta 10kg', 'Grocery', 52464.00),
(105, 'Biscuits', 'Grocery', 27469.99),
(106, 'Jacket', 'Clothing', 30187.24),
(107, 'Headphones', 'Electronics', 39854.96);

-- Insert into Fact Table (10 cleaned rows)

INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_revenue) VALUES
('TXN5000', 20230829, 1, 101, 'CUST045', 3, 3 * 49262.78),
('TXN5001', 20231212, 1, 102, 'CUST021', 11, 11 * 23226.12),
('TXN5002', 20230205, 1, 103, 'CUST019', 20, 20 * 48703.39),
('TXN5003', 20230220, 2, 102, 'CUST007', 14, 14 * 23226.12),
('TXN5005', 20230809, 3, 104, 'CUST027', 12, 12 * 52464.00),
('TXN5008', 20231208, 3, 105, 'CUST030', 9, 9 * 27469.99),
('TXN5010', 20230604, 1, 106, 'CUST031', 15, 15 * 30187.24),
('TXN5033', 20231029, 5, 104, 'CUST017', 8, 8 * 52464.00),
('TXN5044', 20230308, 1, 107, 'CUST036', 12, 12 * 39854.96),
('TXN5059', 20230912, 3, 107, 'CUST009', 1, 1 * 39854.96);
