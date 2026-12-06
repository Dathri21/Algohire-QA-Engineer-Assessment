# Automation Test Suite

## Overview

This folder contains the automation test suite prepared for the Algohire Technologies QA Engineer assessment.

The purpose of the automation suite is to cover important API and website workflows that should be repeatable during regression testing.

## Automation Scope

The planned automation coverage includes:

1. RESTful Booker API health check.
2. Booking creation and response validation.
3. Booking retrieval using the generated booking ID.
4. Booking update and deletion.
5. Validation of negative API scenarios.

## Tools and Technologies

- Python
- Pytest
- Requests
- RESTful Booker public demo API

## Setup

Install the required dependencies:

```bash
pip install -r requirements.txt
```

## Execution

Run the automation tests using:

```bash
pytest -v
```

## Execution Status

The automation scripts are included as assessment materials. They must be executed against the live demo API before their results can be reported as verified.

No successful automation execution is claimed in this document.

## Notes

- The API is a public demo environment and may be reset.
- Test data should be unique where possible.
- Assertions should validate response status codes and important response fields.
- Avoid storing real credentials or authentication tokens in source files.