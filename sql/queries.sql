
-- Algohire Technologies - QA Engineer Assessment
-- SQL Queries and Data Quality Audit
-- Database: PostgreSQL
-- Dataset date context: 01 March 2026

-- =====================================================
-- QUERY 1: List all rooms with confirmed booking count
-- and total confirmed booking value.
-- Include rooms that have zero confirmed bookings.
-- =====================================================

SELECT
    r.roomid,
    r.roomnumber,
    r.type,
    COUNT(b.bookingid) AS confirmed_booking_count,
    COALESCE(SUM(b.totalprice), 0) AS confirmed_booking_value
FROM rooms r
LEFT JOIN bookings b
    ON r.roomid = b.roomid
    AND LOWER(b.bookingstatus) = 'confirmed'
GROUP BY
    r.roomid,
    r.roomnumber,
    r.type
ORDER BY r.roomid;


-- =====================================================
-- QUERY 2: Find guests who have more than one booking.
-- =====================================================

SELECT
    g.guestid,
    g.firstname,
    g.lastname,
    g.email,
    COUNT(b.bookingid) AS booking_count
FROM guests g
JOIN bookings b
    ON g.guestid = b.guestid
GROUP BY
    g.guestid,
    g.firstname,
    g.lastname,
    g.email
HAVING COUNT(b.bookingid) > 1
ORDER BY booking_count DESC;


-- =====================================================
-- QUERY 3: Find rooms available for all nights
-- from 12 March to the morning of 14 March 2026.
--
-- Checkout on 14 March frees the room that morning.
-- Therefore, an overlapping booking must have:
-- checkin before 14 March AND checkout after 12 March.
-- =====================================================

SELECT
    r.roomid,
    r.roomnumber,
    r.type
FROM rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.roomid = r.roomid
      AND LOWER(b.bookingstatus) = 'confirmed'
      AND b.checkin < DATE '2026-03-14'
      AND b.checkout > DATE '2026-03-12'
)
ORDER BY r.roomid;


-- =====================================================
-- QUERY 4: Calculate nights booked per room in March 2026.
-- Clip booking dates to the March reporting period.
-- Ignore invalid or zero-night date ranges.
-- =====================================================

SELECT
    r.roomid,
    r.roomnumber,
    COALESCE(
        SUM(
            GREATEST(
                0,
                LEAST(b.checkout, DATE '2026-04-01')
                - GREATEST(b.checkin, DATE '2026-03-01')
            )
        ), 0
    ) AS nights_booked_in_march
FROM rooms r
LEFT JOIN bookings b
    ON r.roomid = b.roomid
    AND LOWER(b.bookingstatus) = 'confirmed'
    AND b.checkout > b.checkin
    AND b.checkin < DATE '2026-04-01'
    AND b.checkout > DATE '2026-03-01'
GROUP BY
    r.roomid,
    r.roomnumber
ORDER BY r.roomid;


-- =====================================================
-- DATA QUALITY AUDIT 1: Duplicate room numbers
-- =====================================================

SELECT
    roomnumber,
    COUNT(*) AS duplicate_count
FROM rooms
GROUP BY roomnumber
HAVING COUNT(*) > 1;


-- =====================================================
-- DATA QUALITY AUDIT 2: Invalid room prices
-- =====================================================

SELECT *
FROM rooms
WHERE price IS NULL OR price <= 0;


-- =====================================================
-- DATA QUALITY AUDIT 3: Duplicate guest email addresses
-- ignoring case and surrounding spaces.
-- =====================================================

SELECT
    LOWER(TRIM(email)) AS normalized_email,
    COUNT(*) AS guest_count
FROM guests
WHERE email IS NOT NULL
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1;


-- =====================================================
-- DATA QUALITY AUDIT 4: Invalid booking date ranges
-- =====================================================

SELECT *
FROM bookings
WHERE checkout <= checkin;


-- =====================================================
-- DATA QUALITY AUDIT 5: Bookings referencing missing rooms
-- =====================================================

SELECT b.*
FROM bookings b
LEFT JOIN rooms r
    ON b.roomid = r.roomid
WHERE r.roomid IS NULL;


-- =====================================================
-- DATA QUALITY AUDIT 6: Bookings referencing missing guests
-- =====================================================

SELECT b.*
FROM bookings b
LEFT JOIN guests g
    ON b.guestid = g.guestid
WHERE g.guestid IS NULL;


-- =====================================================
-- DATA QUALITY AUDIT 7: Duplicate captured payments
-- =====================================================

SELECT
    bookingid,
    COUNT(*) AS captured_payment_count,
    SUM(amount) AS captured_payment_total
FROM payments
WHERE LOWER(paymentstatus) = 'captured'
GROUP BY bookingid
HAVING COUNT(*) > 1;


-- =====================================================
-- DATA QUALITY AUDIT 8: Payments referencing missing bookings
-- =====================================================

SELECT p.*
FROM payments p
LEFT JOIN bookings b
    ON p.bookingid = b.bookingid
WHERE b.bookingid IS NULL;


-- =====================================================
-- DATA QUALITY AUDIT 9: Captured payments for cancelled bookings
-- =====================================================

SELECT
    p.paymentid,
    p.bookingid,
    p.amount,
    p.paymentstatus,
    b.bookingstatus
FROM payments p
JOIN bookings b
    ON p.bookingid = b.bookingid
WHERE LOWER(p.paymentstatus) = 'captured'
  AND LOWER(b.bookingstatus) = 'cancelled';


-- =====================================================
-- DATA QUALITY AUDIT 10: Messages referencing missing guests
-- =====================================================

SELECT m.*
FROM messages m
LEFT JOIN guests g
    ON m.guestid = g.guestid
WHERE g.guestid IS NULL;


-- =====================================================
-- DATA QUALITY AUDIT 11: Malformed email addresses
-- Basic format check for obvious missing @ or domain.
-- =====================================================

SELECT *
FROM guests
WHERE email IS NULL
   OR email !~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$';
