-- =====================================================
-- 8. SQL SKILLS DEMONSTRATION
-- (SELECT, JOIN, CASE, AGGREGATES, TCL, ACID)
-- =====================================================

-- -----------------------------------------------------
-- 8.1 MULTIPLE SELECT STATEMENTS
-- -----------------------------------------------------

-- List all travellers and their loyalty tier
SELECT
  t.full_name,
  l.tier,
  l.points
FROM traveller t
LEFT JOIN loyalty_account l ON t.traveller_id = l.traveller_id;

-- Show all reservations with route and accommodation
SELECT
  r.reservation_id,
  t.full_name,
  fr.route_code,
  a.name AS accommodation,
  r.reservation_status
FROM reservation r
JOIN traveller t ON r.traveller_id = t.traveller_id
JOIN flight_route fr ON r.route_id = fr.route_id
JOIN accommodation a ON r.accommodation_id = a.accommodation_id;

-- -----------------------------------------------------
-- 8.2 DIFFERENT TYPES OF JOINS
-- -----------------------------------------------------

-- LEFT JOIN: Travellers with or without reservations
SELECT
  t.full_name,
  r.reservation_id
FROM traveller t
LEFT JOIN reservation r ON t.traveller_id = r.traveller_id;

-- RIGHT JOIN: Payments even if reservation data is missing
SELECT
  r.reservation_id,
  p.payment_id,
  p.amount
FROM reservation r
RIGHT JOIN payment_transaction p ON r.reservation_id = p.reservation_id;

-- -----------------------------------------------------
-- 8.3 CASE STATEMENT (MEANINGFUL OUTPUT)
-- -----------------------------------------------------

-- Show payment status in readable format
SELECT
  payment_id,
  amount,
  CASE
    WHEN payment_status = 'PAID' THEN 'Payment Completed'
    WHEN payment_status = 'PENDING' THEN 'Awaiting Payment'
    WHEN payment_status = 'FAILED' THEN 'Payment Failed'
    WHEN payment_status = 'REFUNDED' THEN 'Refund Issued'
  END AS payment_description
FROM payment_transaction;

-- Categorize loyalty points
SELECT
  full_name,
  points,
  CASE
    WHEN points >= 1000 THEN 'High Value Customer'
    WHEN points >= 500 THEN 'Medium Value Customer'
    ELSE 'Regular Customer'
  END AS customer_category
FROM traveller t
JOIN loyalty_account l ON t.traveller_id = l.traveller_id;

-- -----------------------------------------------------
-- 8.4 AGGREGATE FUNCTIONS (MIN, MAX, AVG, COUNT)
-- -----------------------------------------------------

-- Average payment amount
SELECT AVG(amount) AS average_payment
FROM payment_transaction;

-- Maximum and minimum payment
SELECT
  MAX(amount) AS max_payment,
  MIN(amount) AS min_payment
FROM payment_transaction;

-- Number of reservations per traveller
SELECT
  t.full_name,
  COUNT(r.reservation_id) AS total_reservations
FROM traveller t
LEFT JOIN reservation r ON t.traveller_id = r.traveller_id
GROUP BY t.full_name;

-- -----------------------------------------------------
-- 8.5 TRANSACTION CONTROL (TCL) + ACID
-- -----------------------------------------------------

-- Example: Booking confirmation transaction
BEGIN;

UPDATE reservation
SET reservation_status = 'CONFIRMED'
WHERE reservation_id = 1;

INSERT INTO payment_transaction
(reservation_id, amount, payment_channel, payment_date, payment_status)
VALUES
(1, 500, 'Credit Card', CURRENT_DATE, 'PAID');

-- Commit ensures ATOMICITY and CONSISTENCY
COMMIT;

-- Example: Refund with rollback
BEGIN;

INSERT INTO refund_transaction
(payment_id, refund_amount, refund_date, reason)
VALUES
(1, 500, CURRENT_DATE, 'Customer cancellation');

-- Simulate an error
ROLLBACK;

-- -----------------------------------------------------
-- 8.6 ACCESS LEVEL DEMONSTRATION
-- -----------------------------------------------------

-- Admin: full access
-- SET ROLE easytravel_admin;
-- SELECT * FROM traveller;

-- Travel Agent: operational access
-- SET ROLE easytravel_staff;
-- SELECT * FROM reservation;

-- Customer: restricted access (RLS applied)
-- SET ROLE easytravel_traveller;
-- SET app.current_traveller_id = '1';
-- SELECT * FROM reservation;
-- RESET ROLE;
