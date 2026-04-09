-- Step 1: Create Tables
CREATE TABLE clinic_sales (
    sale_id INT PRIMARY KEY,
    sales_channel VARCHAR(50),
    amount DECIMAL(10, 2),
    sale_date DATE
);

CREATE TABLE expenses (
    expense_id INT PRIMARY KEY,
    amount DECIMAL(10, 2),
    expense_date DATE
);

-- Step 2: Insert Sample Data
INSERT INTO clinic_sales VALUES (1, 'Online', 25000, '2026-01-10'), (2, 'Walk-in', 15000, '2026-01-15'), (3, 'Online', 30000, '2026-02-05');
INSERT INTO expenses VALUES (1, 5000, '2026-01-20'), (2, 7000, '2026-02-10');