-- Step 1: Create the Tables
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100)
);

CREATE TABLE items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    rate DECIMAL(10, 2)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE booking_commercials (
    booking_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- Step 2: Insert Sample Data
INSERT INTO users VALUES (1, 'Mani'), (2, 'Rahul');
INSERT INTO items VALUES (101, 'Deluxe Room', 5000.00), (102, 'Breakfast', 500.00);
INSERT INTO bookings VALUES (1, 1, '2021-11-05'), (2, 1, '2021-11-20'), (3, 2, '2021-12-01');
INSERT INTO booking_commercials VALUES (1, 101, 1), (1, 102, 2), (2, 101, 1);