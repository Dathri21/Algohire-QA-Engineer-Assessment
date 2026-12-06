# QA Assessment Report

**Company:** Algohire Technologies  
**Role:** QA Engineer – Fresher Assessment  
**Application Under Test:** Shady Meadows B&B  
**Website:** https://automationintesting.online/  
**API:** https://restful-booker.herokuapp.com/  
**Testing Type:** Manual Website Testing and Exploratory Testing  
**Prepared by:** Amara Dathri Lakshmi Anuhya
**Date:** 5 December 2026

---

## 1. Introduction

This report documents the testing I performed on the Shady Meadows B&B website. I explored the main pages, checked the room availability flow, tried the booking journey, and tested the contact form and admin section.

I focused on understanding how the application behaves from a user's point of view and recording issues whenever the actual behaviour did not match what I expected.

## 2. Scope of Testing

The following areas were explored:

- Home page and navigation
- Room listing and room details
- Room availability search
- Booking journey
- Contact form validation and submission
- Admin login
- Admin rooms section
- Admin report section
- Admin branding section
- Admin messages section

API testing, SQL validation and automation will be documented separately after those activities are performed.

## 3. Test Environment

| Item | Details |
|---|---|
| Application | Shady Meadows B&B |
| Browser | Google Chrome |
| Operating System | Windows 11 |
| Testing Approach | Manual and exploratory |
| Website URL | https://automationintesting.online/ |
| API URL | https://restful-booker.herokuapp.com/ |

## 4. Exploratory Testing Observations

### 4.1 Room Listing

I checked the room listings displayed on the home page.

- Single Room and Double Room were displayed.
- Both room listings showed the same placeholder description.
- Both room images appeared to use the same image.
- The displayed prices were £99 per night for Single Room and £12 per night for Double Room.

These observations need further verification before treating them as confirmed defects.

### 4.2 Room Availability

I changed the check-in and check-out dates and checked the availability results.

The displayed room types updated when I changed the selected dates. The availability search appeared to respond to the selected dates during my testing.

### 4.3 Booking Journey

I selected a room and clicked Book Now.

I observed the following:

- The booking page took noticeably longer to open.
- After selecting Single Room, the next page displayed Double Room – 2 persons.
- After selecting Double Room, the next page displayed Family Room.
- On a subsequent attempt, the booking page displayed a browser error saying the page could not load.
- Reloading the page showed the same error, while other website pages continued to open.

These findings require further investigation and are documented as separate issues.

### 4.4 Contact Form

I checked the contact form with empty and invalid inputs.

The form displayed validation messages for required fields, including Name, Email, Phone, Subject and Message.

When I entered an invalid email address (`test123`), the form displayed the message:

`must be a well-formed email address`

I then entered valid-looking details and submitted the form successfully. The website displayed a confirmation message containing the submitted name and subject.

### 4.5 Admin Section

I logged in to the admin section using the publicly available demo credentials.

I explored the following sections:

- **Rooms:** The room listing and room creation form were visible.
- **Report:** The calendar was displayed and date selection worked. I did not find a report-generation button during this exploration.
- **Branding:** The page contained B&B details, map details, contact details and address fields. Submitting the empty form displayed validation messages.
- **Messages:** The message list was visible, and I opened an individual message to inspect its details.

## 5. Initial Findings

The following issues were observed during exploratory testing:

| ID | Finding | Current Status |
|---|---|---|
| OBS-01 | Booking page failed to load on a subsequent attempt | Observed |
| OBS-02 | Selected room did not match the room shown in the next booking page | Observed |
| OBS-03 | Room images appeared identical | Needs verification |
| OBS-04 | Room descriptions displayed the same placeholder text | Needs verification |
| OBS-05 | Room prices appeared unusual and require business-rule confirmation | Needs verification |

## 6. Limitations

This report currently covers the manual website exploration performed so far.

The following activities are still pending:

- Complete website test case preparation and execution
- RESTful Booker API testing
- SQL query execution and data validation
- Automation test execution
- Additional defect verification and evidence collection

## 7. Conclusion

The initial exploration helped me understand the main website flows and identify areas that need further testing, especially the booking journey and room selection behaviour.

I will update this report as the remaining assessment activities are completed.