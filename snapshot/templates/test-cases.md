# Test Cases Template

Use this template to write individual test cases in BDD (Behavior-Driven Development) format.

---

## Test Case Structure

### Format: Given/When/Then

```
Test Case ID: [TC-XXX]
Test Case Name: [Descriptive name of what's being tested]

Priority: [P0 | P1 | P2 | P3]
Category: [Happy Path | Edge Case | Error | Security | Performance | etc.]
Type: [Unit | Integration | E2E]

Given [initial context/state]
  And [additional context if needed]
When [action or event occurs]
  And [additional action if needed]
Then [expected outcome]
  And [additional expectation if needed]

Test Data:
[Input values, test accounts, etc.]

Expected Result:
[Clear pass/fail criteria]

Actual Result:
[Filled during test execution]

Status: [ ] Not Run | [ ] Passed | [ ] Failed | [ ] Blocked

Notes:
[Any additional context or observations]
```

---

## Test Case Examples

### Example 1: Happy Path Test

```
Test Case ID: TC-AUTH-001
Test Case Name: User can log in with valid credentials

Priority: P0
Category: Happy Path
Type: Integration

Given a registered user with email "user@example.com" and password "SecurePass123!"
  And the user is on the login page
When the user enters their email and password
  And clicks the "Log In" button
Then the user is redirected to the dashboard
  And a welcome message is displayed
  And the user session is active for 30 minutes

Test Data:
- Email: user@example.com
- Password: SecurePass123!

Expected Result:
- HTTP 200 OK
- Redirect to /dashboard
- Session cookie set with HttpOnly, Secure flags
- Welcome message: "Welcome back, [Username]!"

Actual Result:
[To be filled during execution]

Status: [ ] Not Run

Notes:
- This is the primary login flow
- Must work across all browsers
```

---

### Example 2: Edge Case Test

```
Test Case ID: TC-AUTH-002
Test Case Name: User can log in with email containing special characters

Priority: P1
Category: Edge Case
Type: Integration

Given a registered user with email "user+test@sub.example.co.uk"
  And the user is on the login page
When the user enters their email (with plus addressing) and password
  And clicks the "Log In" button
Then the user is logged in successfully
  And redirected to the dashboard

Test Data:
- Email: user+test@sub.example.co.uk
- Password: SecurePass123!

Expected Result:
- Login successful
- Email with special chars (+, subdomains) accepted

Actual Result:
[To be filled during execution]

Status: [ ] Not Run

Notes:
- Plus addressing is commonly used for email filtering
- Many users have emails with subdomains
```

---

### Example 3: Error Scenario Test

```
Test Case ID: TC-AUTH-003
Test Case Name: User receives error message with invalid password

Priority: P0
Category: Error Scenario
Type: Integration

Given a registered user with email "user@example.com"
  And the user is on the login page
When the user enters their email with an incorrect password
  And clicks the "Log In" button
Then the user sees an error message "Invalid email or password"
  And the user remains on the login page
  And the failed login attempt is logged
  And the account is NOT locked (if < 5 failed attempts)

Test Data:
- Email: user@example.com
- Password: WrongPassword123! (incorrect)

Expected Result:
- HTTP 401 Unauthorized
- Error message displayed: "Invalid email or password"
- No redirect
- Account status: Active (not locked)
- Login attempt logged with timestamp

Actual Result:
[To be filled during execution]

Status: [ ] Not Run

Notes:
- Error message should not reveal whether email exists (security)
- Must not lock account on first failed attempt
```

---

### Example 4: Security Test

```
Test Case ID: TC-AUTH-SEC-001
Test Case Name: SQL injection attempt is blocked in login form

Priority: P0
Category: Security
Type: Integration

Given the user is on the login page
When the user enters SQL injection payload in email field: ' OR '1'='1
  And enters any password
  And clicks the "Log In" button
Then the input is sanitized
  And login fails with error message
  And no SQL query is executed
  And the attempt is logged as suspicious activity

Test Data:
- Email: ' OR '1'='1
- Password: anything

Expected Result:
- HTTP 400 Bad Request or 401 Unauthorized
- Error message: "Invalid email or password"
- No database query executed with malicious input
- Security log entry created

Actual Result:
[To be filled during execution]

Status: [ ] Not Run

Notes:
- CRITICAL: Must use parameterized queries or ORM
- This is a common attack vector
```

---

### Example 5: Performance Test

```
Test Case ID: TC-SEARCH-PERF-001
Test Case Name: Search returns results in under 500ms with 1M products

Priority: P1
Category: Performance
Type: Integration

Given a database with 1,000,000 products
  And the user is on the search page
When the user enters search term "laptop"
  And submits the search
Then results are returned in under 500ms (p95)
  And the first page of results (20 items) is displayed
  And results are relevant to the search term

Test Data:
- Search term: "laptop"
- Database: 1M products indexed

Expected Result:
- Response time p95: < 500ms
- Response time p99: < 1000ms
- Results returned: 20 items per page
- Results relevance: > 90% match

Actual Result:
[To be filled during execution - record actual response time]

Status: [ ] Not Run

Notes:
- Use performance monitoring tool (New Relic, etc.)
- Run test multiple times and take average
- Ensure database indexes are in place
```

---

### Example 6: Integration Test

```
Test Case ID: TC-PAY-INT-001
Test Case Name: Payment gateway processes successful payment

Priority: P0
Category: Integration
Type: Integration

Given a user with valid payment information
  And an order total of $99.99
  And the payment gateway (Stripe) is available
When the user submits payment with valid credit card
Then the payment gateway returns success response
  And the order status is updated to "Paid"
  And the user receives payment confirmation email
  And a receipt is generated

Test Data:
- Test credit card: 4242 4242 4242 4242 (Stripe test card)
- Expiry: 12/25
- CVV: 123
- Amount: $99.99

Expected Result:
- HTTP 200 OK from payment gateway
- Payment ID returned
- Order status: "Paid"
- Email sent within 1 minute
- Receipt URL generated

Actual Result:
[To be filled during execution]

Status: [ ] Not Run

Notes:
- Use Stripe test mode
- Verify webhook processing for async confirmation
```

---

### Example 7: Accessibility Test

```
Test Case ID: TC-FORM-A11Y-001
Test Case Name: Form is accessible via keyboard navigation only

Priority: P1
Category: Accessibility
Type: E2E

Given the user is on the registration form
  And the user is using keyboard only (no mouse)
When the user presses Tab to navigate through form fields
  And fills in each field using keyboard
  And presses Enter to submit the form
Then all form fields are reachable via Tab key
  And tab order follows visual flow (top to bottom, left to right)
  And focus indicators are visible on all fields
  And form submits successfully

Test Data:
- Navigate using: Tab, Shift+Tab, Enter, Arrow keys
- Screen reader: Test with NVDA or JAWS

Expected Result:
- All fields reachable via keyboard
- Tab order logical
- Focus visible (outline or highlight)
- No keyboard traps
- Form submits on Enter key

Actual Result:
[To be filled during execution]

Status: [ ] Not Run

Notes:
- Test with screen reader for full accessibility check
- Ensure error messages are announced
```

---

### Example 8: Cross-Browser Test

```
Test Case ID: TC-UI-BROWSER-001
Test Case Name: Registration form renders correctly on all browsers

Priority: P1
Category: Cross-Browser
Type: E2E

Given the user opens the registration page
When the page loads in [Chrome | Firefox | Safari | Edge]
Then the form renders correctly
  And all fields are aligned properly
  And CSS styles are applied
  And JavaScript functionality works
  And form submission works

Test Data:
- Browsers: Chrome 120+, Firefox 121+, Safari 17+, Edge 120+
- Desktop: Windows 11, macOS Sonoma

Expected Result:
- Form layout matches design
- No visual glitches
- All interactive elements work
- Form validates and submits correctly

Actual Result:
[Test on each browser and record results]
- Chrome: [ ] Pass | [ ] Fail - [Notes]
- Firefox: [ ] Pass | [ ] Fail - [Notes]
- Safari: [ ] Pass | [ ] Fail - [Notes]
- Edge: [ ] Pass | [ ] Fail - [Notes]

Status: [ ] Not Run

Notes:
- Use BrowserStack or Sauce Labs for testing
- Focus on layout and functionality, not pixel-perfect
```

---

### Example 9: Regression Test

```
Test Case ID: TC-REG-001
Test Case Name: Existing email/password login still works after adding social auth

Priority: P0
Category: Regression
Type: E2E

Given a user registered before social auth was added
  And the user has email/password credentials
When the user logs in using email and password
Then login succeeds as before
  And user profile data is intact
  And existing features still work

Test Data:
- Email: legacy_user@example.com
- Password: LegacyPass123!
- Account created: Before [date of social auth feature]

Expected Result:
- Login successful
- No data loss or corruption
- All user features work (profile, settings, etc.)

Actual Result:
[To be filled during execution]

Status: [ ] Not Run

Notes:
- Critical to ensure new feature doesn't break existing users
- Test with accounts created before the change
```

---

## Test Case Template (Blank)

```
Test Case ID: TC-[MODULE]-[NUMBER]
Test Case Name: [Descriptive name]

Priority: [ ] P0 | [ ] P1 | [ ] P2 | [ ] P3
Category: [ ] Happy Path | [ ] Edge Case | [ ] Error | [ ] Security | [ ] Performance | [ ] Integration | [ ] Accessibility | [ ] Cross-Browser | [ ] Regression
Type: [ ] Unit | [ ] Integration | [ ] E2E

Given [initial context/state]
  And [additional context]
When [action or event]
  And [additional action]
Then [expected outcome]
  And [additional expectation]

Test Data:
[Input values, test accounts, configuration]

Expected Result:
[Clear pass/fail criteria, including:]
- HTTP status code (if applicable)
- Response format/structure
- UI changes
- Database changes
- External API calls
- Logs/metrics

Actual Result:
[To be filled during test execution]
- What actually happened
- Screenshots (if UI test)
- Error messages
- Logs

Status: [ ] Not Run | [ ] Passed | [ ] Failed | [ ] Blocked

Severity (if failed): [ ] Critical | [ ] Major | [ ] Minor

Notes:
[Any additional context, observations, or blockers]

Related Test Cases:
[Links to related or dependent test cases]

Automation Status: [ ] Manual | [ ] Automated | [ ] In Progress

Automated Test File:
[Path to automated test file, if applicable]
```

---

## Test Case Writing Guidelines

### Good Test Cases

✅ **Clear and Specific**
- "User can upload a 5MB PDF file" (specific)
- NOT "File upload works" (vague)

✅ **One Scenario Per Test**
- Test one thing at a time
- Easier to debug when it fails

✅ **Realistic Test Data**
- Use real-world examples: "josé@example.com", "王芳"
- NOT "test@test.com", "asdf"

✅ **Clear Pass/Fail Criteria**
- "HTTP 200 and user redirected to /dashboard"
- NOT "It works"

✅ **Repeatable**
- Same input = same result every time
- NOT dependent on time, environment, or previous tests

### Bad Test Cases

❌ **Too Vague**
- "Test login functionality" - What aspect? Happy path? Errors?

❌ **Testing Multiple Things**
- "User logs in, updates profile, logs out" - Split into 3 tests

❌ **No Clear Expected Result**
- "Something happens" - What specifically?

❌ **Brittle**
- "Button is exactly 120px wide" - Tests implementation, not behavior

❌ **Not Repeatable**
- "Test passes on Monday but fails on Tuesday" - Fix test data/setup

---

## Test Case Checklist

Before marking a test case as complete:

- [ ] Test case ID is unique
- [ ] Test case name is descriptive
- [ ] Priority is assigned (P0-P3)
- [ ] Category is specified
- [ ] Given/When/Then is clear and complete
- [ ] Test data is provided
- [ ] Expected result has clear pass/fail criteria
- [ ] Test is repeatable
- [ ] Test data can be set up easily
- [ ] Test covers one specific scenario
- [ ] Test is independent (doesn't depend on other tests)

---

## Test Case Execution

### During Execution

1. **Set up test environment** - Ensure test data, accounts, and dependencies are ready
2. **Run the test** - Follow Given/When/Then steps exactly
3. **Record actual result** - What actually happened?
4. **Compare to expected result** - Pass or fail?
5. **Update status** - Mark as Passed, Failed, or Blocked
6. **Log issues** - If failed, create bug report with details

### After Execution

1. **Document results** - Fill in "Actual Result" section
2. **Attach evidence** - Screenshots, logs, error messages
3. **Update metrics** - Test pass/fail count
4. **Report blockers** - Escalate critical failures
5. **Retest after fixes** - Verify bug fixes

---

## Test Data Management

### Test Accounts

Create dedicated test accounts:
```
- Standard user: test_user@example.com / TestPass123!
- Admin user: test_admin@example.com / AdminPass456!
- Premium user: test_premium@example.com / PremiumPass789!
- Suspended user: test_suspended@example.com / SuspendedPass000!
```

### Test Data Reset

Before each test run:
- [ ] Reset database to known state
- [ ] Clear caches
- [ ] Reset test accounts
- [ ] Clear logs
- [ ] Stop background jobs (if applicable)

---

## Automation Notes

### Tests to Automate (Priority)

1. **P0 tests** - Critical paths, run on every commit
2. **Regression tests** - Must always pass
3. **Repetitive tests** - Run frequently
4. **Time-consuming tests** - Too slow to run manually

### Tests to Keep Manual

- Exploratory testing
- Usability testing
- Visual design testing
- One-off tests

---

**Template Usage Tips**:
- Copy the blank template for each new test case
- Group related test cases in the same file/section
- Use consistent naming conventions (TC-MODULE-NUMBER)
- Update test cases as features evolve
- Archive obsolete test cases (don't delete - history matters)
