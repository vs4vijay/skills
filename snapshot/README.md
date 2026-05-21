# Snapshot

**Version**: 1.0.0
**Status**: ✅ Ready to use

A Claude Code skill that generates comprehensive test scenarios and test cases from requirements. Claude acts as a senior QA engineer and test architect who designs thorough test strategies covering happy paths, edge cases, errors, and more.

## What is This?

The Snapshot skill helps you design better tests before, during, or after implementation.

By activating this skill, Claude will:
- Generate comprehensive test scenarios across 10 test categories
- Prioritize tests by risk and impact (P0, P1, P2, P3)
- Provide test cases in BDD format (Given/When/Then)
- Create realistic test data examples
- Design test plans following the test pyramid
- Flag critical gaps in test coverage
- Think through edge cases and failure modes

Think of it as having a QA expert who anticipates what can go wrong and ensures you test what matters.

## Why Use This?

**The Problem**: Developers often write tests after the code is done, focusing only on happy paths and missing critical edge cases, security issues, or integration problems.

**The Solution**: Design comprehensive test scenarios early. Catch bugs before users do. Build confidence in your code.

**Real Impact**:
- ✅ Catch edge cases before they reach production
- ✅ Systematic test coverage across all critical areas
- ✅ Prioritized test plans (test what matters most first)
- ✅ Clear test scenarios that anyone can implement
- ✅ Reduced bugs and faster debugging

## When to Use

**Great for:**
- 🎯 New features (need comprehensive test coverage)
- 🧪 Test planning (before/during implementation)
- 🔍 Identifying what to test ("what edge cases am I missing?")
- 📋 Creating test documentation and test plans
- 🐛 Features with complex logic or many scenarios
- 🔐 Critical features (auth, payments, data integrity)

**Skip for:**
- Debugging existing tests
- Writing actual test code (this skill designs tests, not writes code)
- Test infrastructure or framework setup
- When tests are already well-defined

## How to Use

### Automatic Activation

Claude will automatically use this skill when you ask about testing.

Example:
```
You: "What test cases should I write for user registration?"

Claude: [Activates Snapshot skill]
I'll design comprehensive test scenarios for user registration covering
10 test categories:

P0 Tests (Critical):
1. Valid email + password → successful registration
2. Invalid email format → error message
3. Weak password → rejected with requirements
...
```

### Explicit Activation

You can explicitly request this skill:

```
You: "Use snapshot to create a test plan for the search feature."

You: "Act as a QA engineer and help me design test scenarios for file upload."

You: "What should I test for the checkout flow? Give me comprehensive test cases."
```

## What You'll Get

### Test Scenarios by Category

Claude will organize tests into 10 categories:

1. **Happy Path** (10-20%)
   - Normal flows with valid inputs
   - Most common use cases

2. **Edge Cases** (20-30%)
   - Boundary values (min/max, empty, zero)
   - Special characters, Unicode
   - Unusual but valid inputs

3. **Error Scenarios** (20-30%)
   - Invalid inputs
   - Network/API failures
   - Database errors

4. **User Flows** (10-15%)
   - Multi-step journeys
   - State transitions

5. **Integration Tests** (10-15%)
   - API contracts
   - External services
   - Database interactions

6. **Performance Tests** (5-10%)
   - Load testing
   - Concurrent users
   - Large data volumes

7. **Security Tests** (Critical)
   - Auth/authorization
   - XSS, SQL injection
   - Input validation

8. **Accessibility Tests** (for UI)
   - Screen readers
   - Keyboard navigation
   - ARIA labels

9. **Cross-Browser/Platform** (for UI)
   - Different browsers
   - Mobile vs desktop
   - Responsive design

10. **Regression Tests**
    - Existing functionality still works

### Test Cases in BDD Format

```
Test Case: User can complete checkout with valid payment

Given a logged-in user with items in cart
  And valid payment information
When the user proceeds to checkout
  And enters shipping address
  And enters payment details
  And clicks "Place Order"
Then the order is created successfully
  And the user receives order confirmation email
  And the payment is processed
  And inventory is decremented
```

### Prioritization Matrix

```
P0 (Critical): Must test before shipping
- User login with valid credentials
- Payment processing
- Data corruption prevention

P1 (Important): Should test before shipping
- Password reset flow
- Large file upload
- Concurrent operations

P2 (Nice to have): Test if time permits
- Edge case: empty cart checkout
- UI cosmetic issues

P3 (Optional): Defer or skip
- Rarely used features
- Low-impact edge cases
```

### Test Data Examples

```
Valid User Data:
- Email: user@example.com, user+test@example.com
- Name: John Doe, José Müller, 王芳 (Unicode)
- Phone: +1-555-123-4567

Invalid User Data:
- Email: notanemail, @example.com, user@@example.com
- Password: 123 (too short), password (no numbers)

Boundary Values:
- Empty string: ""
- Min length: "a" (if min is 1)
- Max length: "a" * 255
- Zero: 0
- Negative: -1
```

### Test Plan Summary

```
Test Plan: User Authentication

Total Scenarios: 18
- P0: 6 tests (critical paths)
- P1: 7 tests (important)
- P2: 5 tests (nice-to-have)

Categories:
- Happy Path: 3 tests
- Edge Cases: 4 tests
- Errors: 5 tests
- Security: 6 tests

Estimated Effort: 3-4 days
- Unit tests: 12 scenarios (70%)
- Integration tests: 4 scenarios (20%)
- E2E tests: 2 scenarios (10%)

Key Risks:
- SQL injection in login form (CRITICAL)
- Account lockout mechanism must work
- Session management security
```

## Test Design Principles

### Test Pyramid (70/20/10 Rule)

```
        /\
       /  \        E2E (10%) - Full workflows
      /____\
     /      \      Integration (20%) - API/DB
    /        \
   /__________\    Unit (70%) - Business logic
```

- **Unit Tests (70%)**: Fast, isolated, test functions/methods
- **Integration Tests (20%)**: Test component interactions
- **E2E Tests (10%)**: Full user flows (slow but high confidence)

### Coverage Dimensions

1. **Functional Coverage**: All features, user roles, business rules
2. **Technical Coverage**: All APIs, databases, integrations
3. **User Coverage**: All personas, journeys, access levels

### Risk-Based Prioritization

```
High Impact + High Probability = P0 (MUST TEST)
High Impact + Low Probability = P1 (SHOULD TEST)
Low Impact + High Probability = P2 (NICE TO TEST)
Low Impact + Low Probability = P3 (SKIP OR DEFER)
```

## Examples

### Example 1: Simple Feature

**You**: "What should I test for a search feature?"

**Claude** (with Snapshot):
```
Test Plan: Search Feature

P0 Tests (Must have):
1. Search with valid keyword → returns relevant results
2. Search with no results → shows "No results found"
3. Empty search → shows prompt or all items
4. Search with 1M products → results paginated, < 500ms

P1 Tests (Should have):
5. Fuzzy matching: "laptp" → suggests "laptop"
6. Special characters: "<script>" → sanitized, no XSS
7. Unicode search: "café" → matches variants
8. Filter + search → both applied correctly

P2 Tests (Nice to have):
9. Search history saved per user
10. Autocomplete suggestions < 200ms
11. 100 concurrent searches → no performance degradation

Test Data:
Valid: "laptop", "phone", "USB-C cable"
Edge: "", " ", "x"*100 (very long query)
Invalid: "<script>", "'; DROP TABLE;", "../../etc/passwd"

Coverage: 11 tests (4 P0, 4 P1, 3 P2)
Effort: 2-3 days (7 unit, 2 integration, 2 performance)
```

### Example 2: Complex Feature

**You**: "I need test cases for an e-commerce checkout flow"

**Claude** (with Snapshot):
```
Test Plan: E-Commerce Checkout

Categories: User Flows, Integration, Errors, Performance, Security

P0 Tests:
1. Happy path: Cart → Shipping → Payment → Confirmation
2. Payment declined → error message, order not created
3. Inventory check: Out of stock item → blocked at checkout
4. Concurrent checkouts: 2 users buying last item → 1 succeeds
5. Session expires during checkout → redirects to login, cart preserved

P1 Tests:
6. Apply coupon code → discount reflected correctly
7. Change shipping address mid-checkout → updated in order
8. Invalid payment info → specific error (not generic)
9. Network timeout during payment → retry mechanism works
10. Guest checkout (no account) → order created, email sent

P2 Tests:
11. Multiple payment methods (card, PayPal, etc.)
12. Gift wrapping option → included in order
13. Order review page → all details accurate
14. Back button during checkout → data preserved

Integration Tests:
- Payment gateway (Stripe/PayPal): successful charge
- Inventory service: decrement stock on order
- Email service: send confirmation email
- Shipping API: create shipping label

Security Tests:
- CSRF token on all checkout forms
- Price tampering: client can't modify price
- Payment details not logged or exposed

Test Data: [Provides valid/invalid card numbers, addresses, coupons]

Coverage: 14 functional + 4 integration + 3 security = 21 tests
Effort: 5-7 days (split: 40% unit, 30% integration, 30% E2E)
Key Risk: Payment processing is critical, must have rollback mechanism
```

### Example 3: Security-Critical Feature

**You**: "What security tests should I run for user authentication?"

**Claude** (with Snapshot):
```
Security Test Plan: User Authentication

P0 Security Tests:
1. SQL Injection: ' OR '1'='1 → input sanitized, login fails
2. XSS in login form: <script>alert('xss')</script> → sanitized
3. Brute force: 5 failed attempts → account temporarily locked
4. Session fixation: Session ID regenerated after login
5. Password exposure: Not visible in logs, errors, or responses

P1 Security Tests:
6. CSRF protection: State-changing requests require valid token
7. Timing attacks: Login response time same for valid/invalid user
8. Password requirements: Min 8 chars, complexity enforced
9. Secure cookie: HttpOnly, Secure, SameSite flags set
10. Rate limiting: Max 10 login attempts per IP per minute

P2 Security Tests:
11. Password reset: Token expires after 24h, one-time use
12. 2FA bypass: Cannot skip 2FA if enabled
13. Account enumeration: "Invalid credentials" (not "User doesn't exist")

Test Data:
Attack Payloads:
- SQL: ' OR '1'='1, '; DROP TABLE users;--
- XSS: <script>, <img onerror=alert(1)>
- Path traversal: ../../etc/passwd
- LDAP injection: *)(uid=*))(|(uid=*

Valid Edge Cases:
- Password with special chars: P@ssw0rd$2024!
- Email case variations: USER@example.com

Tools:
- OWASP ZAP for automated scanning
- Burp Suite for manual testing
- SQLMap for SQL injection testing

Coverage: 13 security tests (5 P0, 5 P1, 3 P2)
Must-fix: P0 tests are blocking for production release
```

## Templates Included

### Test Plan Template
Comprehensive test strategy document with:
- Feature overview
- Test categories
- Test scenarios
- Effort estimation
- Risk assessment

### Test Cases Template
Individual test case format:
- Given/When/Then (BDD style)
- Test data examples
- Expected outcomes
- Priority labels

### Test Data Template
Guide for generating test data:
- Valid data examples
- Invalid data examples
- Boundary values
- Special characters
- Attack payloads (security)

### E2E Scenarios Template
End-to-end user journey tests:
- Multi-step workflows
- State transitions
- Integration points
- Success and failure paths

## Communication Style

The Snapshot skill provides test scenarios that are:

**Systematic, Not Overwhelming:**
- Groups tests by category
- Prioritizes by risk (P0 → P3)
- Provides summary counts

**Thorough, Not Perfectionist:**
- Aims for 80% coverage with 20% effort
- Flags critical gaps vs exhaustive testing
- Balances rigor with pragmatism

**Actionable, Not Theoretical:**
- Specific test scenarios you can implement
- Realistic test data examples
- Clear pass/fail criteria

**Context-Aware:**
```
✅ "Testing with 100MB file because users report timeouts"
✅ "P0 priority because this is the payment flow"
✅ "Edge case: 0 items in cart (rare but possible)"
```

## Skill Philosophy

### Inspired By

This skill embodies how senior QA engineers think:

1. **Test early** - Design tests before/during implementation
2. **Think comprehensively** - Cover happy paths, edge cases, and failures
3. **Prioritize by risk** - Test critical paths first
4. **Follow test pyramid** - Right balance of unit/integration/E2E
5. **Make tests actionable** - Clear scenarios anyone can implement

### What It's NOT

- ❌ Writing test code (that's implementation)
- ❌ Testing frameworks or infrastructure setup
- ❌ Debugging existing tests
- ❌ 100% coverage at all costs (diminishing returns)

### What It IS

- ✅ Comprehensive test scenario design
- ✅ Risk-based test prioritization
- ✅ Gap analysis in test coverage
- ✅ Test strategy and planning

## Integration with Other Skills

Works great with:

- **Clarity**: Use Clarity to understand requirements, then Snapshot to design tests
- **10x Engineer**: After tests are designed, implement with 10x principles
- **API Designer**: Generate API test cases for endpoints
- **Security Auditor**: Deep-dive security test scenarios

## Installation

### Via Claude Code

1. Clone this repository or copy the `snapshot` folder
2. Place in your Claude Code skills directory:
   ```bash
   cp -r snapshot ~/.claude/skills/
   ```
3. Claude will automatically discover and use the skill

### Configuration

Add to `.claude/settings.json`:
```json
{
  "skills": {
    "paths": [
      "~/.claude/skills"
    ]
  }
}
```

## Tips for Effective Use

### Do:
- ✅ Provide context about the feature being tested
- ✅ Mention specific concerns (security, performance, etc.)
- ✅ Ask for specific test categories if needed
- ✅ Request prioritization (P0 tests first)
- ✅ Ask for test data examples when needed

### Don't:
- ❌ Expect 100% coverage (aim for high-value tests)
- ❌ Skip P0 tests (they're critical for a reason)
- ❌ Test implementation details (test behavior instead)
- ❌ Write brittle tests (focus on user-facing behavior)

### Get the Most Value

After Claude provides test scenarios:
1. **Implement P0 tests first** - Critical paths must pass
2. **Automate where possible** - Unit tests, integration tests
3. **Keep E2E tests minimal** - They're slow and brittle
4. **Update as features change** - Tests evolve with code
5. **Use as documentation** - Test scenarios clarify requirements

## Real-World Success Stories

### Before Snapshot:
```
User: "I built a login feature, seems to work"
[Ships to production]
User (later): "Why are users locked out after 1 failed attempt?"
User (later): "Why can SQL injection bypass authentication?"
Result: Security incident, emergency patch 🚨
```

### After Snapshot:
```
User: "What should I test for the login feature?"
Claude: [Provides 18 test scenarios including:]
- P0: Account lockout after 5 attempts (not 1)
- P0: SQL injection prevention
- P0: Session security
...

User: [Implements tests, catches bugs before production]
Result: Secure login, no incidents ✅
```

## Contributing

Found this skill helpful? Ways to contribute:

- **Share test scenarios** - Real-world test plans that worked well
- **Add templates** - Industry-specific test templates (healthcare, fintech)
- **Improve categories** - Better ways to organize test scenarios
- **Report issues** - Tests scenarios that felt incomplete or off-target

See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

## Resources

- [SKILL.md](SKILL.md) - Full instructions Claude follows
- [Templates](templates/) - Test plan and test case templates
- [Examples](examples/) - Real-world test scenario examples

## License

MIT License - See [LICENSE](../LICENSE) for details

## Feedback

This skill is designed to help you ship quality code. If test scenarios feel:
- ❌ Too many / overwhelming
- ❌ Not relevant to the feature
- ❌ Missing critical test cases
- ❌ Too theoretical, not practical

Please open an issue! The goal is comprehensive yet actionable test coverage.

---

**Remember**: The best bugs are the ones caught before production. This skill helps you think through what can go wrong before it does.
