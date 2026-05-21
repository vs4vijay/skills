# End-to-End (E2E) Test Scenarios Template

This template guides you in creating comprehensive end-to-end test scenarios that cover full user journeys from start to finish.

---

## E2E Testing Overview

### What are E2E Tests?

End-to-end tests verify complete user workflows through the entire system, from UI to database and back. They simulate real user behavior and ensure all components work together correctly.

### When to Use E2E Tests

- **Critical user paths** (login, checkout, signup)
- **Multi-step workflows** (onboarding, complex forms)
- **Cross-system integrations** (payment gateway, email service)
- **Business-critical features** (data export, report generation)

### E2E Test Pyramid Position

```
       /\
      /E2E\      10% - Full user workflows
     /_____\
    /       \    20% - API/Service integration
   /  Inte- \
  /  gration \  70% - Business logic
 /____________\
     Unit
```

**Keep E2E tests to ~10% of total tests** - they're slow, brittle, and expensive to maintain.

---

## E2E Scenario Template

```
Scenario ID: [E2E-XXX]
Scenario Name: [Descriptive user journey name]

Priority: [P0 | P1 | P2]
User Persona: [Who is performing this journey?]
Estimated Duration: [How long does this test take to run?]

Preconditions:
- [What must be true before starting?]
- [Test data requirements]
- [External services status]

User Journey:

Step 1: [Action]
Given [context]
When [user action]
Then [expected outcome]
  And [UI state]
  And [data change]

Step 2: [Next action]
When [user continues]
Then [expected outcome]
  And [UI state]

[Continue for all steps...]

Final State:
- [What is the end state?]
- [Database changes]
- [Notifications/emails sent]
- [External API calls made]

Alternative Paths:
- [What if user does X instead?]
- [Error scenarios within this flow]

Postconditions:
- [What cleanup is needed after test?]

Success Criteria:
- [ ] All steps complete without errors
- [ ] Expected data persisted
- [ ] UI reflects changes
- [ ] External integrations successful

Test Data Required:
[Specific accounts, products, configuration needed]

Browser/Device:
[Chrome, Firefox, Safari, Mobile, etc.]

Status: [ ] Not Run | [ ] Passed | [ ] Failed | [ ] Blocked

Notes:
[Any additional context]
```

---

## Example E2E Scenarios

### Example 1: User Registration and First Login

```
Scenario ID: E2E-AUTH-001
Scenario Name: New user registers and completes first login

Priority: P0
User Persona: First-time visitor
Estimated Duration: 3 minutes

Preconditions:
- Clean database (no existing user with test email)
- Email service is available
- Application is running and accessible

User Journey:

Step 1: Navigate to Registration Page
Given the user is on the homepage
When the user clicks "Sign Up" button
Then the registration page is displayed
  And the URL is /register
  And the registration form is visible

Step 2: Fill Registration Form
Given the user is on the registration page
When the user enters:
  - Email: newuser@example.com
  - Password: SecurePass123!
  - Name: John Doe
  - Accepts terms and conditions
  And clicks "Create Account" button
Then the account is created
  And the user sees "Please check your email to verify your account"
  And a verification email is sent to newuser@example.com

Step 3: Verify Email
Given the user received the verification email
When the user clicks the verification link in the email
Then the user is redirected to the login page
  And sees "Email verified successfully. Please log in."

Step 4: First Login
Given the user is on the login page
  And the account is verified
When the user enters:
  - Email: newuser@example.com
  - Password: SecurePass123!
  And clicks "Log In" button
Then the user is logged in successfully
  And redirected to the onboarding/dashboard page
  And sees a welcome message "Welcome, John Doe!"
  And a session cookie is set

Step 5: Verify Profile
Given the user is logged in
When the user navigates to profile page
Then the user sees their profile information:
  - Email: newuser@example.com
  - Name: John Doe
  - Account status: Active
  - Registration date: [today's date]

Final State:
- User account created in database with status: Active
- Email verified: true
- Session active for user
- Welcome email sent (optional)
- User profile complete

Alternative Paths:
- Email already exists → Error shown at Step 2
- Verification link expired → User must request new link
- Invalid password at login → Error message, retry allowed

Postconditions:
- Delete test user account: newuser@example.com
- Clear session cookies
- Clear email queue

Success Criteria:
- [X] User can register with valid information
- [X] Verification email sent and received
- [X] Email verification works
- [X] User can log in after verification
- [X] Profile shows correct information

Test Data Required:
- Email: newuser@example.com (must not exist before test)
- Password: SecurePass123!
- Name: John Doe

Browser/Device:
- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Mobile Safari (iOS)

Status: [ ] Not Run

Notes:
- This tests the critical happy path for new user acquisition
- Must work reliably across all browsers
- Email service must be working or mocked
```

---

### Example 2: E-Commerce Checkout Flow

```
Scenario ID: E2E-CHECKOUT-001
Scenario Name: User browses, adds to cart, and completes checkout

Priority: P0
User Persona: Returning customer with saved payment info
Estimated Duration: 5 minutes

Preconditions:
- User account exists: customer@example.com / TestPass123!
- Payment gateway (Stripe) is in test mode
- Product catalog has at least 3 products in stock
- Email service is available

User Journey:

Step 1: Log In
Given the user is on the homepage
When the user logs in with customer@example.com
Then the user is redirected to the homepage
  And sees personalized greeting "Welcome back, Jane!"

Step 2: Browse Products
Given the user is on the homepage
When the user clicks "Shop" or navigates to /products
Then the product catalog page is displayed
  And shows at least 3 products with prices

Step 3: Add Product to Cart
Given the user is on the product catalog page
When the user clicks "Add to Cart" on "Laptop - $999.99"
Then a success message appears: "Added to cart"
  And the cart icon shows badge: "1"

Step 4: Add Another Product
Given the user has 1 item in cart
When the user clicks "Add to Cart" on "Mouse - $29.99"
Then a success message appears: "Added to cart"
  And the cart icon shows badge: "2"

Step 5: View Cart
Given the user has 2 items in cart
When the user clicks the cart icon
Then the cart page is displayed at /cart
  And shows:
    - Laptop - $999.99 x 1 = $999.99
    - Mouse - $29.99 x 1 = $29.99
    - Subtotal: $1,029.98
    - Tax: $82.40 (8%)
    - Total: $1,112.38

Step 6: Update Quantity
Given the user is viewing the cart
When the user changes Mouse quantity from 1 to 2
Then the cart updates:
  - Mouse - $29.99 x 2 = $59.98
  - Subtotal: $1,059.97
  - Tax: $84.80
  - Total: $1,144.77

Step 7: Proceed to Checkout
Given the user has items in cart
When the user clicks "Proceed to Checkout"
Then the checkout page is displayed at /checkout
  And shows order summary on the right

Step 8: Enter Shipping Address
Given the user is on the checkout page
When the user enters:
  - Name: Jane Doe
  - Address: 123 Main St
  - City: Springfield
  - State: IL
  - ZIP: 62701
  And clicks "Continue to Payment"
Then shipping options are displayed:
  - Standard (5-7 days) - $9.99
  - Express (2-3 days) - $24.99

Step 9: Select Shipping
Given shipping options are displayed
When the user selects "Standard - $9.99"
Then the total updates to $1,154.76 (items + tax + shipping)
  And payment form is displayed

Step 10: Enter Payment
Given the payment form is displayed
When the user enters:
  - Card number: 4242 4242 4242 4242 (Stripe test card)
  - Expiry: 12/25
  - CVV: 123
  - Name: Jane Doe
  And clicks "Place Order"
Then a loading indicator appears
  And after ~2 seconds, order confirmation page is displayed

Step 11: Order Confirmation
Given the order was placed successfully
Then the confirmation page shows:
  - Order number: #123456
  - Order total: $1,154.76
  - Estimated delivery: [5-7 days from now]
  - Message: "Thank you for your order!"
  And a confirmation email is sent to customer@example.com

Step 12: Verify Order in Account
Given the user is logged in
When the user navigates to "My Orders" page
Then the new order appears:
  - Order #123456
  - Status: Processing
  - Total: $1,154.76
  - Date: [today]

Final State:
- Order created in database with status: Processing
- Payment processed via Stripe (charged $1,154.76)
- Inventory decremented: Laptop -1, Mouse -2
- Order confirmation email sent
- Cart is now empty
- Order appears in user's order history

Alternative Paths:
- Out of stock during checkout → Error, remove item
- Payment declined → Error message, retry allowed
- Coupon code applied → Discount reflected in total
- Guest checkout (no account) → Skip login step

Postconditions:
- Refund test payment via Stripe
- Restore inventory: Laptop +1, Mouse +2
- Delete test order from database
- Clear cart for test user

Success Criteria:
- [X] User can browse products
- [X] Items can be added to cart
- [X] Cart calculates totals correctly
- [X] Shipping address can be entered
- [X] Payment processes successfully
- [X] Order confirmation is shown
- [X] Order appears in order history
- [X] Confirmation email sent

Test Data Required:
- User: customer@example.com / TestPass123!
- Products: Laptop ($999.99), Mouse ($29.99) - must be in stock
- Payment: Stripe test card 4242 4242 4242 4242

Browser/Device:
- Chrome (desktop)
- Safari (mobile)

Status: [ ] Not Run

Notes:
- This is the most critical revenue-generating flow
- Must work flawlessly on desktop and mobile
- Payment processing is real (test mode) so refund is needed
- Test on multiple browsers before release
```

---

### Example 3: Password Reset Flow

```
Scenario ID: E2E-AUTH-002
Scenario Name: User resets forgotten password and logs in

Priority: P1
User Persona: Existing user who forgot password
Estimated Duration: 3 minutes

Preconditions:
- User account exists: resetuser@example.com / OldPass123!
- Email service is available
- Password reset tokens expire after 1 hour

User Journey:

Step 1: Navigate to Login
Given the user is on the homepage
When the user clicks "Log In"
Then the login page is displayed at /login

Step 2: Initiate Password Reset
Given the user is on the login page
When the user clicks "Forgot Password?"
Then the password reset page is displayed at /forgot-password
  And shows email input field

Step 3: Submit Email for Reset
Given the user is on the password reset page
When the user enters email: resetuser@example.com
  And clicks "Send Reset Link"
Then a success message appears: "If that email exists, we've sent a reset link"
  And a password reset email is sent to resetuser@example.com
  And the email contains a reset link valid for 1 hour

Step 4: Click Reset Link
Given the user received the reset email
When the user clicks the reset link in the email
Then the user is redirected to /reset-password?token=...
  And the password reset form is displayed
  And shows two password fields

Step 5: Enter New Password
Given the user is on the password reset form
When the user enters:
  - New password: NewSecurePass456!
  - Confirm password: NewSecurePass456!
  And clicks "Reset Password"
Then the password is reset successfully
  And the user sees "Password reset successful. Please log in."
  And is redirected to the login page

Step 6: Log In with New Password
Given the user is on the login page
  And the password was just reset
When the user enters:
  - Email: resetuser@example.com
  - Password: NewSecurePass456! (new password)
  And clicks "Log In"
Then the user is logged in successfully
  And redirected to the dashboard

Step 7: Verify Old Password No Longer Works
Given the user logs out
When the user tries to log in with:
  - Email: resetuser@example.com
  - Password: OldPass123! (old password)
Then login fails with error: "Invalid email or password"

Final State:
- User's password is updated in database (hashed)
- Password reset token is invalidated (one-time use)
- User can log in with new password
- Old password no longer works

Alternative Paths:
- Email doesn't exist → Still shows success (security: don't reveal if email exists)
- Reset link expired → Error message, must request new link
- Passwords don't match → Error: "Passwords do not match"
- Weak password → Error: "Password must be at least 8 characters..."

Postconditions:
- Reset user password back to: OldPass123! (for repeatability)
- Clear password reset tokens
- Clear email queue

Success Criteria:
- [X] User can request password reset
- [X] Reset email is sent
- [X] Reset link works within 1 hour
- [X] New password can be set
- [X] User can log in with new password
- [X] Old password no longer works
- [X] Reset token is one-time use only

Test Data Required:
- User: resetuser@example.com / OldPass123! (existing)
- New password: NewSecurePass456!

Browser/Device:
- Chrome (latest)

Status: [ ] Not Run

Notes:
- Security-critical: Reset tokens must expire and be one-time use
- Test with expired token (set system time forward or use short expiry)
- Ensure old password is invalidated
```

---

### Example 4: Multi-User Collaboration Scenario

```
Scenario ID: E2E-COLLAB-001
Scenario Name: Two users collaborate on a shared document

Priority: P2
User Persona: Team members (User A and User B)
Estimated Duration: 5 minutes

Preconditions:
- Two user accounts exist:
  - usera@example.com / PassA123!
  - userb@example.com / PassB123!
- Real-time collaboration feature enabled
- WebSocket server is running

User Journey:

[User A Actions]

Step 1a: User A Logs In
Given User A opens the application
When User A logs in with usera@example.com
Then User A sees their dashboard

Step 2a: User A Creates Document
Given User A is on the dashboard
When User A clicks "New Document"
  And enters title: "Team Meeting Notes"
  And clicks "Create"
Then a new document is created
  And User A is on the document editor page

Step 3a: User A Shares Document
Given User A is editing the document
When User A clicks "Share"
  And enters userb@example.com
  And sets permission to "Can Edit"
  And clicks "Send Invite"
Then User B receives an email invite
  And User A sees "Shared with userb@example.com"

[User B Actions - Parallel]

Step 1b: User B Logs In
Given User B opens the application (new browser/tab)
When User B logs in with userb@example.com
Then User B sees their dashboard

Step 2b: User B Receives Invite
Given User B is on the dashboard
  And User A shared the document
Then User B sees a notification: "usera@example.com shared a document with you"
When User B clicks the notification
Then User B is taken to the shared document

[Concurrent Editing]

Step 4: User A Types
Given both users are viewing the document
When User A types: "Meeting agenda: 1. Project updates"
Then the text appears in User A's editor
  And within 1 second, the text appears in User B's editor
  And User B sees an indicator: "User A is typing..."

Step 5: User B Types
Given both users are viewing the document
When User B types on a new line: "2. Budget discussion"
Then the text appears in User B's editor
  And within 1 second, the text appears in User A's editor
  And User A sees an indicator: "User B is typing..."

Step 6: Conflict Resolution
Given both users edit the same line simultaneously
When User A changes line 1 to: "Meeting agenda (Updated): 1. Project updates"
  And User B changes line 1 to: "Meeting agenda [Draft]: 1. Project updates"
Then the system resolves the conflict (last-write-wins or CRDT)
  And both users see the same final text
  And no data is lost

Step 7: User A Saves
Given both users have made edits
When User A clicks "Save" (or auto-save triggers)
Then the document is saved to database
  And both users see "Saved" indicator
  And revision history is updated

Step 8: User B Views History
Given the document has been saved
When User B clicks "History"
Then revision history is displayed showing:
  - [timestamp] User A created document
  - [timestamp] User A added text
  - [timestamp] User B added text
  - [timestamp] Document saved

Final State:
- Document exists in database with final content
- Both users have edit permissions
- Revision history shows all changes
- Real-time sync worked correctly

Alternative Paths:
- User B loses connection → Changes queued, synced on reconnect
- Permission changed mid-edit → User B becomes view-only
- Document deleted by User A → User B sees "Document no longer available"

Postconditions:
- Delete test document
- Remove share permissions
- Clear notifications

Success Criteria:
- [X] User A can create and share document
- [X] User B receives and can access shared document
- [X] Real-time updates work in both directions
- [X] Typing indicators show correctly
- [X] Conflicts are resolved without data loss
- [X] Document saves correctly
- [X] Revision history is accurate

Test Data Required:
- User A: usera@example.com / PassA123!
- User B: userb@example.com / PassB123!
- Document title: "Team Meeting Notes"

Browser/Device:
- Two separate browser sessions (or incognito mode)
- Chrome + Firefox (test cross-browser sync)

Status: [ ] Not Run

Notes:
- Requires running WebSocket server
- Test network interruptions (disconnect User B mid-edit)
- Verify conflict resolution algorithm (CRDT, OT, or last-write-wins)
```

---

## E2E Test Best Practices

### Do:
- ✅ Test critical user paths only
- ✅ Use realistic user workflows
- ✅ Wait for async operations (loading, API calls)
- ✅ Clean up test data after each test
- ✅ Use stable selectors (data-testid, not CSS classes)
- ✅ Take screenshots on failure for debugging
- ✅ Run E2E tests in CI/CD pipeline

### Don't:
- ❌ Test every possible scenario (that's what unit tests are for)
- ❌ Hard-code waits (use smart waits for elements)
- ❌ Share state between tests (each test should be independent)
- ❌ Test non-critical flows (low ROI for E2E)
- ❌ Use fragile selectors (nth-child, CSS classes)

---

## E2E Test Tools

### Popular E2E Frameworks

**Playwright**:
```javascript
test('user can log in', async ({ page }) => {
  await page.goto('/login');
  await page.fill('[data-testid="email"]', 'user@example.com');
  await page.fill('[data-testid="password"]', 'Pass123!');
  await page.click('[data-testid="login-button"]');
  await expect(page).toHaveURL('/dashboard');
});
```

**Cypress**:
```javascript
it('user can log in', () => {
  cy.visit('/login');
  cy.get('[data-testid="email"]').type('user@example.com');
  cy.get('[data-testid="password"]').type('Pass123!');
  cy.get('[data-testid="login-button"]').click();
  cy.url().should('include', '/dashboard');
});
```

**Selenium**:
```python
def test_user_login(driver):
    driver.get('http://localhost:3000/login')
    driver.find_element(By.ID, 'email').send_keys('user@example.com')
    driver.find_element(By.ID, 'password').send_keys('Pass123!')
    driver.find_element(By.ID, 'login-button').click()
    assert '/dashboard' in driver.current_url
```

---

## E2E Test Checklist

Before running E2E tests:
- [ ] Test environment is running (app, database, services)
- [ ] Test data is seeded
- [ ] External services are available (or mocked)
- [ ] Browser/driver is installed and up-to-date
- [ ] Network is stable

During E2E test execution:
- [ ] Wait for async operations (don't use hard-coded waits)
- [ ] Take screenshots at key steps (for debugging)
- [ ] Log test progress (which step is running)
- [ ] Handle flaky tests (retry on network issues)

After E2E test execution:
- [ ] Clean up test data (delete users, orders, files)
- [ ] Clear browser state (cookies, local storage)
- [ ] Report failures with screenshots and logs
- [ ] Archive test results

---

**Template Usage Tips**:
- Focus on critical user paths (login, checkout, signup)
- Keep E2E tests to ~10% of total test suite
- Write detailed steps (someone else should be able to follow)
- Include alternative paths and error scenarios
- Always clean up test data after each test
- Use realistic test data (not "test@test.com")
- Run E2E tests in CI/CD pipeline before deployment
