# Contributing to Snapshot

Thank you for your interest in improving the Snapshot skill! This document explains how to contribute to make test scenario design better for everyone.

---

## What We're Looking For

### 1. Test Scenario Patterns
- Better ways to structure test scenarios
- Domain-specific test patterns (e.g., fintech, healthcare, e-commerce)
- Framework-specific test templates (Jest, Pytest, JUnit, Cypress)
- Test scenarios that prevent common production bugs
- Real-world test cases that caught critical issues

### 2. Test Data Examples
- Realistic test data for different domains
- Edge case data that reveals bugs
- Attack payloads for security testing
- Boundary value examples
- Mock data generation strategies

### 3. Test Coverage Improvements
- Missing test categories
- Better prioritization frameworks
- Coverage metrics and thresholds
- Gap analysis techniques

### 4. Real-World Examples
- Actual test plans that worked well in production
- Test scenarios that caught critical bugs
- Industry-specific examples (healthcare, fintech, IoT, etc.)
- Both good and bad examples (what works and what doesn't)

### 5. Templates & Checklists
- Framework-specific templates (React Testing Library, etc.)
- API testing templates (REST, GraphQL, gRPC)
- Performance testing templates
- Security testing checklists (OWASP Top 10)
- Accessibility testing checklists (WCAG 2.1)

### 6. Documentation Improvements
- Clarifications where test guidance is confusing
- Better explanations of test strategies
- More examples of effective test scenarios
- Visual diagrams (test pyramid, prioritization matrix)

---

## How to Contribute

### Reporting Issues

If the skill generates test scenarios that:
- ❌ Miss critical test categories
- ❌ Include irrelevant or low-value tests
- ❌ Overwhelm with too many test cases
- ❌ Don't match real-world testing needs

**Please open an issue** with:
1. What feature you asked to test
2. What test scenarios Claude provided
3. What was missing or incorrect
4. What would have been more useful

### Suggesting Improvements

**Open an issue** or **pull request** with:
1. What you're improving (be specific)
2. Why it's better than the current approach
3. Examples of when to use it
4. Any trade-offs or considerations

### Adding New Content

#### Adding Test Scenario Patterns

Create or update files in `examples/` with:

```markdown
## Pattern Name

### Scenario
[Describe when this pattern applies]

### Test Categories Relevant
[Which of the 10 test categories apply?]

### Example Test Cases
[Show actual test scenarios in Given/When/Then format]

Given [context]
When [action]
Then [expected outcome]

### Why This Works
[Explain what bugs this catches or what coverage it provides]

### Common Pitfalls
[What to avoid when testing this pattern]

### Real-World Example
[Has this caught actual bugs? Share the story]
```

#### Adding Templates

Add new templates to `templates/` with:
- Clear structure (headings, sections, checklists)
- Examples of filled-in templates
- Guidance on when to use each section
- Both detailed and quick-reference versions

#### Adding Test Data Examples

Add realistic test data to `templates/test-data.md`:
- Valid data examples (common and edge cases)
- Invalid data examples (format errors, constraint violations)
- Boundary values (min, max, zero, empty)
- Special characters (Unicode, symbols, injection payloads)
- Attack vectors (XSS, SQL injection, path traversal)

#### Improving SKILL.md

When updating the core skill instructions (`SKILL.md`):
1. **Test thoroughly** - Try it with multiple feature types
2. **Keep it focused** - Claude's context window matters
3. **Provide examples** - Show, don't just tell
4. **Maintain structure** - Follow existing section format
5. **Explain reasoning** - Help Claude understand WHY, not just WHAT
6. **Prioritize coverage** - Balance thoroughness with practicality

---

## Contribution Guidelines

### Style Guide

**Test scenarios should be**:
- ✅ Specific and actionable (not vague)
- ✅ Realistic (not theoretical edge cases)
- ✅ Prioritized (P0 critical → P3 optional)
- ✅ Organized by category (happy path, edge cases, errors, etc.)
- ✅ Written in Given/When/Then format (BDD style)
- ✅ Include test data examples where relevant

**Avoid**:
- ❌ Theoretical tests ("what if aliens attack the server")
- ❌ Implementation-specific tests ("variable X should be 42")
- ❌ Brittle tests (too tightly coupled to current implementation)
- ❌ Too many tests (100+ scenarios = overwhelming)
- ❌ Obvious tests that don't add value ("function returns a value")

### Code of Conduct

- Be respectful and collaborative
- Focus on making test scenarios more effective
- Assume good intent from others
- Provide constructive feedback
- Welcome newcomers
- Share knowledge from real-world testing experience

### Testing Your Changes

Before submitting:

1. **Test with multiple feature types**
   - Simple CRUD feature
   - Complex workflow (multi-step)
   - Integration-heavy feature (external APIs)
   - Security-critical feature (auth, payments)
   - Performance-critical feature (search, real-time)

2. **Check that test scenarios**:
   - Cover all relevant test categories
   - Are prioritized by risk (P0 → P3)
   - Include realistic test data
   - Follow test pyramid (70/20/10)
   - Catch real bugs (not just pass all the time)
   - Are clear enough for anyone to implement

3. **Verify coverage**:
   - Happy path covered
   - Edge cases identified
   - Error scenarios included
   - Security considerations addressed
   - Performance implications noted

---

## Contribution Process

### For Small Changes
(typos, clarifications, minor improvements)

1. Fork the repository
2. Make your changes
3. Submit a pull request with:
   - Clear description of what changed
   - Why the change improves test coverage

### For Large Changes
(new test categories, major restructuring)

1. **Open an issue first** to discuss
2. Get feedback on the approach
3. Implement the changes
4. Submit PR with:
   - Link to the issue
   - Examples of improved test scenarios
   - Testing you did (which features you tested it with)
   - Any trade-offs or limitations

---

## What Makes a Good Contribution?

### ✅ Great Contributions

**Example 1: Domain-Specific Test Pattern**
```
Added: E-commerce checkout test pattern

Includes test scenarios for:
- Cart management (add, remove, update quantities)
- Inventory validation (out of stock, low stock)
- Payment processing (success, decline, timeout)
- Shipping calculation (domestic, international, express)
- Tax calculation (different states/countries)
- Coupon/promo code application
- Order confirmation and notifications

Tested with: 3 e-commerce projects, caught 12 bugs in staging
Example bugs caught: Race condition on last item, tax miscalculation
```

**Example 2: Improved Test Category**
```
Updated: Security testing section

Changes:
- Added OWASP Top 10 coverage checklist
- Included common attack payloads (XSS, SQLi, CSRF)
- Added authentication/authorization test scenarios
- Included data sanitization tests
- Added secure defaults validation

Why better: More comprehensive, catches common vulnerabilities
Real-world impact: Prevented SQL injection in login form
```

**Example 3: Test Data Library**
```
Added: Comprehensive email test data

Valid emails:
- Standard: user@example.com
- Plus addressing: user+tag@example.com
- Subdomain: user@mail.example.com
- International: user@例え.jp
- Quoted: "user name"@example.com

Invalid emails:
- Missing @: userexample.com
- Double @@: user@@example.com
- Invalid chars: user@exam ple.com
- No domain: user@
- No local: @example.com

Why useful: Covers 95% of email validation test cases
```

### ❌ Less Helpful Contributions

**Example 1: Too Theoretical**
```
Added 50 test cases for quantum computing edge cases
```
**Why**: Not practical for most developers, won't happen in real projects

**Example 2: Too Generic**
```
Added test: "Feature should work correctly"
```
**Why**: Vague, doesn't provide specific scenario or pass/fail criteria

**Example 3: Too Implementation-Specific**
```
Test: Variable "userCount" should be incremented by 1
```
**Why**: Tests implementation details, not user-facing behavior

---

## Areas We Need Help

### High Priority

1. **Framework-Specific Templates**
   - Jest + React Testing Library
   - Pytest for Python
   - JUnit for Java
   - Cypress for E2E
   - Playwright for E2E

2. **API Testing Patterns**:
   - REST API test scenarios
   - GraphQL query/mutation tests
   - gRPC service tests
   - WebSocket/real-time tests
   - API versioning tests

3. **Mobile Testing**:
   - iOS app test scenarios
   - Android app test scenarios
   - Cross-platform (React Native, Flutter)
   - Mobile-specific edge cases (offline, permissions)

4. **Domain-Specific Patterns**:
   - Healthcare/HIPAA compliance
   - Financial/payment processing
   - E-commerce/retail
   - SaaS/multi-tenancy
   - IoT/embedded systems

### Medium Priority

5. **Performance Testing**:
   - Load testing scenarios
   - Stress testing patterns
   - Scalability test cases
   - Performance benchmarks by feature type

6. **Security Testing**:
   - OWASP Top 10 test scenarios
   - Penetration testing checklist
   - Common vulnerability test cases
   - Secure coding validation tests

7. **Accessibility Testing**:
   - WCAG 2.1 Level AA checklist
   - Screen reader test scenarios
   - Keyboard navigation tests
   - Color contrast validation

### Lower Priority

8. **Advanced Patterns**:
   - Microservices testing
   - Contract testing (Pact)
   - Chaos engineering tests
   - Canary deployment testing
   - A/B testing validation

9. **Test Automation**:
   - CI/CD integration patterns
   - Test data management
   - Test environment setup
   - Flaky test prevention

---

## Examples We Need

### Feature-Specific Test Plans
- Authentication (OAuth, SSO, MFA)
- File upload/download
- Real-time features (chat, notifications)
- Data import/export
- Reporting and analytics
- Admin dashboards
- User permissions/RBAC

### Industry-Specific Test Plans
- Healthcare: HIPAA compliance, PHI handling
- Finance: PCI-DSS, transaction processing
- E-commerce: Checkout, inventory, payments
- Education: LMS, grading, student data
- Legal: Document management, e-signature

### Technology-Specific Test Plans
- Serverless functions (AWS Lambda, etc.)
- Microservices architecture
- Event-driven systems
- Real-time streaming (Kafka, etc.)
- Machine learning models

---

## Recognition

Contributors will be:
- Listed in the skill's README
- Credited in the CHANGELOG
- Thanked in release notes
- Mentioned in documentation

Significant contributions may lead to co-maintainer status.

---

## Questions?

- **Issues**: Open a GitHub issue
- **Discussions**: Use GitHub Discussions for ideas/questions
- **Email**: [If you have a private way to reach maintainers]

---

## Testing Guidelines

When adding test scenarios, ensure they:

### Have Clear Pass/Fail Criteria
✅ Good: "User receives confirmation email within 1 minute"
❌ Bad: "Email stuff works"

### Use Realistic Test Data
✅ Good: "user@example.com", "José Müller", "王芳"
❌ Bad: "test@test.com", "asdf", "User 1"

### Cover Both Positive and Negative Cases
✅ Good: Valid input → success, Invalid input → specific error
❌ Bad: Only tests happy path

### Follow Test Pyramid
✅ Good: 70% unit, 20% integration, 10% E2E
❌ Bad: 100% E2E tests (slow, brittle, expensive)

### Are Maintainable
✅ Good: Tests behavior, not implementation
❌ Bad: Breaks when internal variable name changes

---

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

## Thank You!

Every contribution makes test coverage better for developers everywhere. Whether you're adding a test scenario, fixing a typo, or sharing a real-world example, your help is appreciated!

Better tests = fewer bugs = happier users. 🎯
