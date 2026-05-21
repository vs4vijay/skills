# Test Scenario Examples

This file provides real-world test scenario examples for common features. Use these as templates for your own test planning.

---

## Authentication Features

### User Login

```
Test Plan: User Login

P0 Tests (Critical):

1. Valid Login - Happy Path
   Given a registered user with valid credentials
   When the user enters email and password
   And clicks "Log In"
   Then the user is authenticated
   And redirected to the dashboard
   And session cookie is set (HttpOnly, Secure)

2. Invalid Password
   Given a registered user
   When the user enters correct email but wrong password
   Then login fails with error: "Invalid email or password"
   And user remains on login page
   And failed attempt is logged
   And account is NOT locked (if < 5 attempts)

3. Account Lockout
   Given a registered user
   When the user enters wrong password 5 times consecutively
   Then the account is temporarily locked (15 minutes)
   And error message: "Too many failed attempts. Try again in 15 minutes."
   And admin notification is sent (optional)

4. SQL Injection Prevention
   Given the login form
   When the user enters: ' OR '1'='1 in email field
   Then input is sanitized
   And login fails (no SQL executed)
   And suspicious activity is logged

5. Session Expiration
   Given a logged-in user
   When 30 minutes pass with no activity
   Then the session expires
   And user is redirected to login page
   And message: "Your session has expired. Please log in again."

P1 Tests (Important):

6. Email Case Insensitive
   Given a user registered with USER@example.com
   When the user logs in with user@example.com (lowercase)
   Then login succeeds (email comparison is case-insensitive)

7. Remember Me
   Given the user checks "Remember Me" during login
   When the user logs in successfully
   Then session persists for 30 days (not 30 minutes)
   And session cookie has extended expiry

8. Concurrent Sessions
   Given a logged-in user on Device A
   When the same user logs in on Device B
   Then both sessions are active (or configurable: Device A logs out)

9. XSS in Login Form
   Given the login form
   When the user enters: <script>alert('xss')</script>
   Then input is sanitized
   And script is not executed
   And login fails gracefully

P2 Tests (Nice to Have):

10. Login via Enter Key
    Given the user is on the login form
    When the user fills email and password
    And presses Enter (instead of clicking button)
    Then the form submits and login proceeds

11. Password Visibility Toggle
    Given the user is on the login form
    When the user clicks the "Show Password" icon
    Then the password is visible in plain text
    When clicked again, password is masked

12. Keyboard Navigation
    Given the user is on the login form
    When the user uses Tab to navigate fields
    Then focus order is: Email → Password → Remember Me → Log In button
    And focus is visible

Test Data:
Valid:
- user@example.com / SecurePass123!
- admin@example.com / AdminPass456!

Invalid:
- user@example.com / wrongpass (invalid password)
- notanemail / password (invalid email)
- ' OR '1'='1 / anything (SQL injection)

Coverage: 12 scenarios (5 P0, 4 P1, 3 P2)
Estimated Effort: 2-3 days
```

---

## Search Functionality

### Product Search

```
Test Plan: Product Search

P0 Tests (Critical):

1. Search with Results
   Given a database with 1000+ products
   When the user searches for "laptop"
   Then relevant results are returned (< 500ms)
   And results are sorted by relevance
   And first page shows 20 results

2. Search with No Results
   Given the search index
   When the user searches for "xyznonexistent"
   Then "No results found" message is displayed
   And suggestions are shown (optional): "Did you mean...?"

3. Empty Search
   Given the user is on the search page
   When the user submits an empty search query
   Then all products are displayed (or prompt to enter query)

4. Performance with Large Dataset
   Given a database with 1M+ products
   When the user searches for common term
   Then results return in < 500ms (p95)
   And < 1000ms (p99)

P1 Tests (Should Have):

5. Fuzzy Matching
   Given the user misspells a word
   When the user searches for "laptp" (missing 'o')
   Then results for "laptop" are shown
   And message: "Showing results for 'laptop'"

6. Special Characters
   Given the user enters special characters
   When the user searches for "<script>alert(1)</script>"
   Then input is sanitized (no XSS)
   And search is performed safely

7. Unicode Search
   Given international product names
   When the user searches for "café" or "王芳"
   Then results match Unicode characters correctly
   And accents/diacritics are handled properly

8. Filters + Search
   Given the user applies filters (category, price range)
   And enters a search term
   When the user submits
   Then results match BOTH search term AND filters

9. Sort Options
   Given search results are displayed
   When the user changes sort: Relevance → Price (Low to High)
   Then results re-sort correctly
   And page state is maintained

P2 Tests (Nice to Have):

10. Search History
    Given a logged-in user
    When the user performs multiple searches
    Then search history is saved
    And accessible from search bar (dropdown)

11. Autocomplete
    Given the user is typing in search bar
    When the user types "lap"
    Then autocomplete suggestions appear (< 200ms)
    Showing: "laptop", "lap desk", "laparoscopic tools"

12. Voice Search (if supported)
    Given the user clicks microphone icon
    When the user says "laptop"
    Then speech is converted to text
    And search is performed

Performance Tests:

- Normal load: 100 concurrent searches → < 500ms response
- Peak load: 1000 concurrent searches → < 1000ms response
- Stress test: Increase load until failure

Test Data:
Valid queries: "laptop", "phone", "USB-C cable", "王芳"
Edge: "", " " (whitespace), "a" (single char), "x"*200 (very long)
Invalid: "<script>", "'; DROP TABLE;", "../../etc/passwd"

Coverage: 12 functional + 3 performance = 15 scenarios
Estimated Effort: 3-4 days
```

---

## File Upload

### Document Upload

```
Test Plan: Document Upload

P0 Tests (Critical):

1. Upload Valid File
   Given a user on the upload page
   When the user selects a 5MB PDF file
   And clicks "Upload"
   Then the file is uploaded successfully
   And a preview/thumbnail is generated
   And success message: "File uploaded successfully"

2. File Type Validation
   Given the user selects an .exe file
   When the user tries to upload
   Then upload is rejected immediately
   And error: "Only PDF, DOC, DOCX, TXT files are allowed"

3. File Size Limit
   Given a file larger than 50MB
   When the user tries to upload
   Then upload is rejected before starting
   And error: "File size must be under 50MB"

4. Virus Scanning
   Given a file with EICAR test signature (test virus)
   When the user uploads the file
   Then the file is scanned
   And upload is blocked
   And error: "File contains malware and was rejected"
   And incident is logged

P1 Tests (Important):

5. Multiple File Upload
   Given the user selects 5 files (total 40MB)
   When the user uploads all
   Then all files are uploaded successfully
   And stored separately
   And list of uploaded files is shown

6. Filename Sanitization
   Given a file named "file&name?.pdf"
   When the user uploads the file
   Then filename is sanitized to "file_name.pdf"
   And file is stored with safe name

7. Network Interruption
   Given a file upload is in progress (50% complete)
   When network connection is lost
   Then upload pauses or fails gracefully
   And user sees error: "Upload failed. Please retry."
   And option to retry is provided

8. Upload Without Authentication
   Given an unauthenticated user
   When the user tries to upload a file
   Then upload is blocked
   And redirect to login page
   And message: "Please log in to upload files"

P2 Tests (Nice to Have):

9. Drag-and-Drop Upload
   Given the user drags a file over the upload area
   When the user drops the file
   Then upload starts (same as button click)

10. Upload Progress Indicator
    Given a large file (20MB) is uploading
    When the user watches the upload
    Then progress bar shows accurate percentage
    And estimated time remaining is displayed

11. Cancel Upload
    Given an upload is in progress
    When the user clicks "Cancel"
    Then upload stops immediately
    And file is NOT saved
    And user can start new upload

Integration Tests:

- File stored in S3/cloud storage (not local disk)
- Thumbnail generated for images
- OCR extraction for scanned PDFs (if applicable)
- Metadata extracted (file size, type, upload date)

Security Tests:

- Path traversal: filename "../../etc/passwd" → sanitized
- Double extension: "file.pdf.exe" → rejected (if .exe not allowed)
- Null byte: "file.pdf\x00.exe" → sanitized or rejected

Test Data:
Valid files:
- small.pdf (1 KB)
- medium.pdf (5 MB)
- large.pdf (49.9 MB)
- document.docx (2 MB)
- image.jpg (500 KB)

Invalid files:
- virus.exe (blocked by type)
- huge.pdf (51 MB - exceeds limit)
- eicar.txt (EICAR test virus signature)

Edge cases:
- empty.pdf (0 bytes)
- ファイル.pdf (Unicode filename)
- file_with_no_extension

Coverage: 11 functional + 4 integration + 3 security = 18 scenarios
Estimated Effort: 4-5 days
Key Risk: Virus scanning is critical, must not skip
```

---

## Payment Processing

### Checkout Payment

```
Test Plan: Payment Processing

P0 Tests (Critical):

1. Successful Payment
   Given a user with valid payment info
   And an order total of $99.99
   When the user submits payment with valid card
   Then payment gateway returns success
   And order status → "Paid"
   And user receives confirmation email
   And receipt is generated

2. Payment Declined
   Given a user with invalid/declined card
   When the user submits payment
   Then payment gateway returns decline
   And order is NOT created
   And error: "Payment declined. Please use a different card."
   And user can retry with different card

3. Payment Timeout
   Given payment gateway is slow/unavailable
   When the user submits payment
   And gateway doesn't respond within 10 seconds
   Then request times out
   And error: "Payment timed out. Please try again."
   And payment is NOT charged (verify with gateway)

4. Double Charge Prevention
   Given a user submits payment
   When the user clicks "Pay" button multiple times quickly
   Then only ONE payment is processed
   And duplicate requests are ignored (idempotency)

P1 Tests (Important):

5. 3D Secure Authentication
   Given a card that requires 3D Secure
   When the user submits payment
   Then 3D Secure challenge is displayed
   When the user completes authentication
   Then payment proceeds

6. Refund
   Given an order was paid successfully
   When admin issues a refund
   Then payment gateway processes refund
   And order status → "Refunded"
   And user receives refund confirmation email
   And amount is credited back to card (verify with gateway)

7. Partial Payment/Split Payment
   Given an order total of $200
   When the user pays $100 with Card A
   And $100 with Card B
   Then both payments process
   And order is marked as "Paid" only when total reached

8. Currency Conversion
   Given an order in USD
   When a user pays with card in EUR
   Then currency conversion is applied
   And user sees total in their currency
   And exchange rate is logged

P2 Tests (Nice to Have):

9. Saved Payment Methods
   Given a user has saved payment methods
   When the user selects a saved card
   Then CVV is still required (security)
   And payment processes with saved card

10. Payment Receipt
    Given an order was paid
    When the user views order details
    Then a downloadable receipt (PDF) is available
    And shows itemized breakdown

Integration Tests:

- Stripe API: successful charge, decline, refund
- PayPal: redirect flow, callback handling
- Webhook processing: async payment confirmation
- Fraud detection: flagging suspicious transactions

Security Tests:

- Card numbers never logged (PCI compliance)
- CVV never stored (PCI compliance)
- CSRF token on payment form
- HTTPS only (no HTTP)
- Rate limiting: max 5 payment attempts per minute

Test Data:
Valid (Stripe test cards):
- 4242 4242 4242 4242 (success)
- 4000 0000 0000 0077 (success with 3D Secure)

Declined:
- 4000 0000 0000 0002 (card declined)
- 4000 0000 0000 0069 (expired card)

Amounts:
- $0.50 (minimum)
- $99.99 (typical)
- $9,999.99 (high value)

Coverage: 10 functional + 4 integration + 5 security = 19 scenarios
Estimated Effort: 5-7 days
Key Risk: Payment processing is revenue-critical, must be bulletproof
```

---

## API Testing

### REST API Endpoints

```
Test Plan: User API Endpoints

P0 Tests (Critical):

1. GET /api/users/:id - Success
   Given a user exists with ID 123
   When GET /api/users/123
   Then response: 200 OK
   And body contains:
   {
     "id": 123,
     "email": "user@example.com",
     "name": "John Doe",
     "role": "user"
   }
   And password is NOT included in response

2. GET /api/users/:id - Not Found
   Given no user exists with ID 999
   When GET /api/users/999
   Then response: 404 Not Found
   And body: { "error": "User not found" }

3. POST /api/users - Create User
   Given valid user data
   When POST /api/users
   Body:
   {
     "email": "newuser@example.com",
     "password": "SecurePass123!",
     "name": "New User"
   }
   Then response: 201 Created
   And body contains created user (with ID)
   And password is hashed in database

4. POST /api/users - Duplicate Email
   Given a user exists with email user@example.com
   When POST /api/users with same email
   Then response: 409 Conflict
   And body: { "error": "Email already exists" }

5. POST /api/users - Invalid Data
   Given invalid user data (missing email)
   When POST /api/users
   Body: { "password": "Pass123!", "name": "User" }
   Then response: 400 Bad Request
   And body: { "error": "Email is required" }

P1 Tests (Important):

6. PUT /api/users/:id - Update User
   Given a user exists with ID 123
   When PUT /api/users/123
   Body: { "name": "Updated Name" }
   Then response: 200 OK
   And user's name is updated in database

7. DELETE /api/users/:id - Delete User
   Given a user exists with ID 123
   When DELETE /api/users/123
   Then response: 204 No Content
   And user is deleted from database

8. GET /api/users - Pagination
   Given 100 users exist
   When GET /api/users?page=2&limit=20
   Then response: 200 OK
   And body contains users 21-40
   And headers include pagination info

9. Authentication Required
   Given an unauthenticated request
   When GET /api/users/123 (without auth token)
   Then response: 401 Unauthorized
   And body: { "error": "Authentication required" }

10. Authorization - User Can't Access Others' Data
    Given User A is authenticated (ID 123)
    When GET /api/users/456 (User B's data)
    Then response: 403 Forbidden
    And body: { "error": "Access denied" }

Security Tests:

- Rate limiting: 100 requests per minute per IP → 429 Too Many Requests
- SQL injection in query params: /api/users?id=' OR '1'='1 → sanitized
- XSS in request body: { "name": "<script>alert(1)</script>" } → sanitized
- Invalid JSON: { "name": "User" (missing brace) → 400 Bad Request

Performance Tests:

- GET /api/users (1000 users): < 100ms response
- POST /api/users: < 200ms response
- 100 concurrent requests: no 500 errors, < 500ms response

Test Data:
Valid:
- POST: { "email": "user@example.com", "password": "Pass123!", "name": "John" }

Invalid:
- Missing field: { "password": "Pass123!" } (no email)
- Invalid email: { "email": "notanemail", "password": "Pass123!" }
- Weak password: { "email": "user@example.com", "password": "123" }

Coverage: 10 functional + 4 security + 3 performance = 17 scenarios
Estimated Effort: 3-4 days
```

---

## Accessibility Testing

### Form Accessibility

```
Test Plan: Registration Form Accessibility (WCAG 2.1 AA)

P0 Tests (Critical):

1. Keyboard Navigation
   Given the registration form
   When the user navigates using only keyboard (Tab, Shift+Tab)
   Then all fields are reachable
   And tab order is logical (top-to-bottom, left-to-right)
   And focus is visible on all elements
   And no keyboard traps exist

2. Form Labels
   Given the registration form
   Then all input fields have associated <label> elements
   And labels are properly linked (for="" or wrapped)
   And labels are visible (not placeholder-only)

3. Error Messages
   Given the user submits form with invalid data
   When validation errors occur
   Then errors are announced by screen reader
   And error messages are associated with fields (aria-describedby)
   And fields with errors have aria-invalid="true"

4. Screen Reader Compatibility
   Given a blind user with NVDA screen reader
   When the user navigates the form
   Then all fields, labels, and errors are announced correctly
   And instructions are provided for complex fields

P1 Tests (Important):

5. Color Contrast
   Given the form is displayed
   Then all text meets 4.5:1 contrast ratio (normal text)
   And large text meets 3:1 contrast ratio
   And focus indicators meet 3:1 contrast ratio

6. Focus Management
   Given the user submits the form with errors
   When validation fails
   Then focus moves to first error field
   And user doesn't have to search for errors

7. Skip Links
   Given the user is on the page
   When the user presses Tab (first time)
   Then a "Skip to main content" link appears
   And activating it skips navigation

8. Form Instructions
   Given the password field has requirements
   Then instructions are visible before field
   And announced by screen reader
   Example: "Password must be at least 8 characters with uppercase, lowercase, and number"

P2 Tests (Nice to Have):

9. High Contrast Mode
   Given Windows High Contrast Mode is enabled
   Then form is still usable
   And focus indicators are visible

10. Zoom/Magnification
    Given the user zooms page to 200%
    Then form is still usable
    And no horizontal scrolling required
    And text doesn't overlap

Testing Tools:
- axe DevTools (automated accessibility scan)
- WAVE (Web Accessibility Evaluation Tool)
- NVDA or JAWS screen reader (manual testing)
- Keyboard only (disconnect mouse)

WCAG 2.1 AA Checklist:
- [X] Perceivable: Alt text, contrast, not color-only
- [X] Operable: Keyboard accessible, no traps, skip links
- [X] Understandable: Labels, instructions, error messages
- [X] Robust: Valid HTML, ARIA where needed

Coverage: 10 scenarios (4 P0, 4 P1, 2 P2)
Estimated Effort: 2-3 days
Note: Must test with actual screen readers, not just automated tools
```

---

## Performance Testing

### Load Testing

```
Test Plan: API Load Testing

Normal Load:
- 100 concurrent users
- 1000 requests per minute
- Duration: 10 minutes
- Expected: < 200ms response time (p95)

Peak Load:
- 500 concurrent users
- 5000 requests per minute
- Duration: 10 minutes
- Expected: < 500ms response time (p95)

Stress Test:
- Start: 100 users
- Ramp up: +100 users every minute
- Stop when: Response time > 2000ms or errors > 5%
- Goal: Find system breaking point

Endurance Test:
- 200 concurrent users
- Duration: 2 hours
- Goal: Detect memory leaks, resource exhaustion

Scenarios to Test:
1. Homepage load
2. Search query
3. Product detail page
4. Add to cart
5. Checkout (read-only, no actual payments)

Metrics to Track:
- Response time (p50, p95, p99)
- Throughput (requests per second)
- Error rate (%)
- CPU usage (%)
- Memory usage (%)
- Database connections

Success Criteria:
- Normal load: p95 < 200ms, error rate < 0.1%
- Peak load: p95 < 500ms, error rate < 1%
- No memory leaks in endurance test
- System recovers after stress test

Tools:
- k6 (load testing)
- Locust (Python-based)
- JMeter (Java-based)
- Artillery (Node.js-based)
```

---

**Usage Tips**:
- Use these examples as starting points
- Adapt to your specific feature requirements
- Prioritize based on risk and impact (P0 → P3)
- Include realistic test data
- Test happy paths, edge cases, and error scenarios
- Always clean up test data after execution
