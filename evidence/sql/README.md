# SQL Data Verification Evidence

**Database:** PostgreSQL  
**Dataset:** Algohire QA Assessment Dataset  
**Reference Date:** 1 March 2026

## SQL Testing Scope

The prepared SQL file covers the four required business queries:

1. List all rooms with confirmed booking count and total booking value, including rooms with zero bookings.
2. Identify guests with more than one booking using GROUP BY and HAVING.
3. Identify rooms available for the complete period from 12 March to the morning of 14 March 2026.
4. Calculate the number of nights booked per room during March 2026.

## Data Quality Audit

The dataset was reviewed for potential integrity issues, including:

- Duplicate room numbers.
- Missing and zero room prices.
- Duplicate guest information.
- Invalid guest email format.
- Missing room and guest references.
- Invalid booking date ranges.
- Zero-night bookings.
- Overlapping reservations.
- Inconsistent booking status values.
- Duplicate captured payments.
- Payments linked to missing bookings.
- Captured payments associated with cancelled bookings.
- Messages linked to missing guests.

## Business Impact

These conditions may affect room availability, booking totals, guest identification, payment reconciliation and reporting accuracy.

Each finding should be validated against the database schema and actual query output before being reported as a confirmed defect.

## Execution Status

**Prepared – Not Executed**

The SQL queries have not yet been run against a PostgreSQL database. Therefore, no query output or database constraint failure is claimed as verified.

## Evidence to Attach

If SQL execution is completed, include:

- Query screenshots or exported results.
- Database error messages, if any.
- The relevant records supporting each finding.
- A brief explanation of the potential business impact.

