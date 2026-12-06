# API Testing Evidence

**Application:** RESTful Booker  
**Base URL:** https://restful-booker.herokuapp.com/  
**API Documentation:** https://restful-booker.herokuapp.com/apidoc/index.html

## Testing Scope

The prepared API collection covers the following areas:

1. Health check using the ping endpoint.
2. Authentication with valid credentials.
3. Authentication with invalid credentials.
4. Booking creation with valid data.
5. Retrieving booking IDs and booking details.
6. Full booking update using PUT.
7. Partial booking update using PATCH.
8. Booking deletion.
9. Retrieving a deleted booking.
10. Invalid booking ID.
11. Missing required fields.
12. Invalid booking date range.
13. Updating a booking without authentication.
14. Unsupported HTTP method.

## Chained Request Flow

The planned API flow uses runtime variables:

- `token` – stores the authentication token.
- `bookingId` – stores the ID returned after booking creation.

The intended sequence is:

Authentication → Create Booking → Retrieve Booking → Update Booking → Partial Update → Delete Booking → Verify Deletion.

## Validation Approach

The collection includes assertions for:

- HTTP status codes.
- Required response fields.
- Booking ID generation.
- Updated booking values.
- Response time.
- Deleted booking availability.

## Execution Status

**Prepared – Not Executed**

The Postman collection has been prepared, but live API execution and response verification have not been completed.

No API pass/fail results are claimed.

## Evidence to Attach

If API execution is completed, save genuine screenshots or exported results showing:

- Successful authentication response.
- Booking creation response and generated ID.
- Booking retrieval response.
- Update response.
- Negative scenario responses.
- Postman test results.

Do not add fabricated screenshots or response outputs.