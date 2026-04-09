-- Q2: Billing for November 2021
SELECT b.booking_id, SUM(bc.quantity * i.rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE b.date BETWEEN '2021-11-01' AND '2021-11-30'
GROUP BY b.booking_id;

-- Q3: Users with total bills > 1000
SELECT u.name, SUM(bc.quantity * i.rate) AS total_spent
FROM users u
JOIN bookings b ON u.user_id = b.user_id
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
GROUP BY u.user_id
HAVING total_spent > 1000;

-- Q5: 2nd Highest Bill Amount
SELECT SUM(bc.quantity * i.rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
GROUP BY bc.booking_id
ORDER BY bill_amount DESC
LIMIT 1 OFFSET 1;