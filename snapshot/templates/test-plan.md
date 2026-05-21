# Test Plan Template

Use this template to create comprehensive test plans for features.

---

## Feature Overview

**Feature Name**: [What are we testing?]

**Description**: [One paragraph describing the feature]

**Priority**: [ ] Critical | [ ] High | [ ] Medium | [ ] Low

**Release Target**: [Sprint/Date]

**Related Documentation**: [Links to requirements, design docs, etc.]

---

## Test Scope

### In Scope
What will be tested:
- [ ] Functional testing
- [ ] Integration testing
- [ ] Performance testing
- [ ] Security testing
- [ ] Accessibility testing
- [ ] Cross-browser/platform testing
- [ ] Regression testing

### Out of Scope
What will NOT be tested in this cycle:
- [List what's deferred or excluded]

---

## Test Strategy

### Test Approach

Follow the **test pyramid**:
```
       /\
      /  \      E2E Tests: [X scenarios]
     /____\
    /      \    Integration Tests: [Y scenarios]
   /        \
  /__________\  Unit Tests: [Z scenarios]
```

**Distribution Target**:
- Unit Tests: [70%] - [Number] scenarios
- Integration Tests: [20%] - [Number] scenarios
- E2E Tests: [10%] - [Number] scenarios

### Test Categories

Select applicable categories from the 10 test categories:

- [ ] **Happy Path** - Normal user flows
- [ ] **Edge Cases** - Boundary values, special characters
- [ ] **Error Scenarios** - Invalid inputs, failures
- [ ] **User Flows** - Multi-step journeys
- [ ] **Integration** - External APIs, services
- [ ] **Performance** - Load, stress, scalability
- [ ] **Security** - Auth, XSS, injection, CSRF
- [ ] **Accessibility** - Screen readers, keyboard nav
- [ ] **Cross-Platform** - Browsers, devices, OS
- [ ] **Regression** - Existing functionality

---

## Test Scenarios

### Priority 0: Critical (Must Test Before Release)

Tests that MUST pass before shipping. These cover critical user paths and data integrity.

**Total P0 Scenarios**: [Number]

#### Happy Path Tests

| ID | Test Scenario | Given | When | Then | Status |
|----|---------------|-------|------|------|--------|
| P0-H-01 | [Description] | [Context] | [Action] | [Expected] | [ ] |
| P0-H-02 | [Description] | [Context] | [Action] | [Expected] | [ ] |

#### Error Scenarios

| ID | Test Scenario | Given | When | Then | Status |
|----|---------------|-------|------|------|--------|
| P0-E-01 | [Description] | [Context] | [Action] | [Expected] | [ ] |
| P0-E-02 | [Description] | [Context] | [Action] | [Expected] | [ ] |

#### Security Tests

| ID | Test Scenario | Given | When | Then | Status |
|----|---------------|-------|------|------|--------|
| P0-S-01 | [Description] | [Context] | [Action] | [Expected] | [ ] |
| P0-S-02 | [Description] | [Context] | [Action] | [Expected] | [ ] |

---

### Priority 1: Important (Should Test Before Release)

Important scenarios that should be tested but aren't blocking for release.

**Total P1 Scenarios**: [Number]

#### Edge Cases

| ID | Test Scenario | Given | When | Then | Status |
|----|---------------|-------|------|------|--------|
| P1-EC-01 | [Description] | [Context] | [Action] | [Expected] | [ ] |
| P1-EC-02 | [Description] | [Context] | [Action] | [Expected] | [ ] |

#### Integration Tests

| ID | Test Scenario | Given | When | Then | Status |
|----|---------------|-------|------|------|--------|
| P1-I-01 | [Description] | [Context] | [Action] | [Expected] | [ ] |
| P1-I-02 | [Description] | [Context] | [Action] | [Expected] | [ ] |

---

### Priority 2: Nice to Have (Test If Time Permits)

Lower-priority scenarios that provide additional confidence but aren't critical.

**Total P2 Scenarios**: [Number]

| ID | Test Scenario | Given | When | Then | Status |
|----|---------------|-------|------|------|--------|
| P2-01 | [Description] | [Context] | [Action] | [Expected] | [ ] |
| P2-02 | [Description] | [Context] | [Action] | [Expected] | [ ] |

---

### Priority 3: Optional (Defer or Skip)

Very low-priority scenarios that can be deferred to later releases.

**Total P3 Scenarios**: [Number]

| ID | Test Scenario | Given | When | Then | Status |
|----|---------------|-------|------|------|--------|
| P3-01 | [Description] | [Context] | [Action] | [Expected] | [ ] |

---

## Test Data

### Valid Test Data

**Users:**
```
- Standard user: user@example.com / SecurePass123!
- Admin user: admin@example.com / AdminPass456!
- International user: josé@例え.jp / Pássw0rd$789
```

**Input Data:**
```
[Provide realistic, valid test data for the feature]
```

### Invalid Test Data

**Users:**
```
- Invalid email: notanemail, user@@example.com
- Weak password: 123, password
```

**Input Data:**
```
[Provide invalid data that should trigger errors]
```

### Boundary Values

```
- Empty: ""
- Minimum: [min valid value]
- Maximum: [max valid value]
- Exceeds max: [value beyond limit]
- Zero: 0
- Negative: -1
```

### Special Characters / Attack Payloads

**For Security Testing:**
```
- XSS: <script>alert('xss')</script>, <img onerror=alert(1)>
- SQL Injection: ' OR '1'='1, '; DROP TABLE users;--
- Path Traversal: ../../etc/passwd
- LDAP Injection: *)(uid=*))(|(uid=*
```

---

## Test Environment

### Environment Setup

**Required Environments:**
- [ ] Development (for unit/integration tests)
- [ ] Staging (for E2E tests)
- [ ] Production-like (for performance tests)

**Test Data Setup:**
- [ ] Database seeded with test data
- [ ] Test user accounts created
- [ ] External API mocks/stubs configured

**Dependencies:**
- [ ] [External API/Service 1] - [Status]
- [ ] [External API/Service 2] - [Status]
- [ ] [Database] - [Status]

---

## Integration Points

### External Services

List all external integrations that need testing:

| Service | Purpose | Test Required | Mock/Stub Available |
|---------|---------|---------------|---------------------|
| [API 1] | [Description] | [ ] Yes / [ ] No | [ ] Yes / [ ] No |
| [API 2] | [Description] | [ ] Yes / [ ] No | [ ] Yes / [ ] No |

### API Contracts

Document API contracts to test:
```
Endpoint: [HTTP Method] /api/path
Request:
{
  "field": "value"
}

Expected Response (200 OK):
{
  "result": "success"
}

Error Response (400 Bad Request):
{
  "error": "Invalid input"
}
```

---

## Performance Requirements

### Expected Load

- **Concurrent Users**: [Number]
- **Requests per Second**: [Number]
- **Data Volume**: [Number of records]

### Performance Targets

| Metric | Target | Threshold | Status |
|--------|--------|-----------|--------|
| Response Time (p95) | < 200ms | < 500ms | [ ] |
| Response Time (p99) | < 500ms | < 1000ms | [ ] |
| Throughput | > 1000 req/s | > 500 req/s | [ ] |
| Error Rate | < 0.1% | < 1% | [ ] |

### Performance Test Scenarios

- [ ] Normal load (expected concurrent users)
- [ ] Peak load (2x expected concurrent users)
- [ ] Stress test (increase load until system fails)
- [ ] Endurance test (sustained load for [X hours/days])

---

## Security Testing

### Security Checklist

**Authentication & Authorization:**
- [ ] Unauthenticated users cannot access protected resources
- [ ] Users can only access their own data
- [ ] Role-based access control enforced
- [ ] Session expires after inactivity
- [ ] Password requirements enforced (length, complexity)

**Input Validation:**
- [ ] XSS prevention (all user input sanitized)
- [ ] SQL injection prevention (parameterized queries)
- [ ] CSRF protection (tokens on state-changing operations)
- [ ] Path traversal prevention (file uploads, downloads)
- [ ] Command injection prevention

**Data Protection:**
- [ ] Sensitive data encrypted at rest
- [ ] Sensitive data encrypted in transit (HTTPS)
- [ ] PII not exposed in logs or error messages
- [ ] Secure defaults (cookies: HttpOnly, Secure, SameSite)

**Rate Limiting:**
- [ ] API rate limiting enforced
- [ ] Brute force protection (account lockout)
- [ ] DDoS mitigation

---

## Accessibility Testing

### WCAG 2.1 Level AA Checklist

**Perceivable:**
- [ ] All images have alt text
- [ ] Color contrast meets 4.5:1 ratio (text)
- [ ] Color not the only means of conveying information
- [ ] Video/audio has captions/transcripts

**Operable:**
- [ ] All functionality available via keyboard
- [ ] No keyboard traps
- [ ] Focus visible on all interactive elements
- [ ] Skip links provided for navigation

**Understandable:**
- [ ] Form fields have associated labels
- [ ] Error messages are clear and specific
- [ ] Instructions provided for complex inputs

**Robust:**
- [ ] Valid HTML/ARIA markup
- [ ] Screen reader compatible (NVDA, JAWS, VoiceOver)
- [ ] Semantic HTML used

---

## Cross-Browser/Platform Testing

### Browsers

| Browser | Version | Desktop | Mobile | Status |
|---------|---------|---------|--------|--------|
| Chrome | Latest | [ ] | [ ] | [ ] |
| Firefox | Latest | [ ] | [ ] | [ ] |
| Safari | Latest | [ ] | [ ] | [ ] |
| Edge | Latest | [ ] | [ ] | [ ] |

### Devices

| Device | OS | Screen Size | Status |
|--------|----|-----------|----- ---|
| Desktop | Windows 11 | 1920x1080 | [ ] |
| Desktop | macOS | 1920x1080 | [ ] |
| Tablet | iPad OS | 768x1024 | [ ] |
| Mobile | iOS | 375x667 | [ ] |
| Mobile | Android | 360x640 | [ ] |

### Responsive Design

- [ ] Mobile (320px - 480px)
- [ ] Tablet (481px - 768px)
- [ ] Desktop (769px - 1920px)
- [ ] Large desktop (1921px+)

---

## Regression Testing

### Critical Paths to Verify

List existing functionality that must still work after this change:

- [ ] [Critical feature 1 - e.g., User login]
- [ ] [Critical feature 2 - e.g., Payment processing]
- [ ] [Critical feature 3 - e.g., Data export]

### Previous Bug Fixes to Verify

List bug fixes that should not reappear:

| Bug ID | Description | Test to Verify | Status |
|--------|-------------|----------------|--------|
| BUG-123 | [Description] | [Test scenario] | [ ] |
| BUG-456 | [Description] | [Test scenario] | [ ] |

---

## Test Execution

### Timeline

| Phase | Start Date | End Date | Owner | Status |
|-------|------------|----------|-------|--------|
| Unit Tests | [Date] | [Date] | [Name] | [ ] |
| Integration Tests | [Date] | [Date] | [Name] | [ ] |
| E2E Tests | [Date] | [Date] | [Name] | [ ] |
| Performance Tests | [Date] | [Date] | [Name] | [ ] |
| Security Tests | [Date] | [Date] | [Name] | [ ] |
| Regression Tests | [Date] | [Date] | [Name] | [ ] |

### Effort Estimation

| Test Type | Estimated Hours | Actual Hours | Notes |
|-----------|----------------|--------------|-------|
| Unit Tests | [X hours] | | |
| Integration Tests | [Y hours] | | |
| E2E Tests | [Z hours] | | |
| Performance Tests | [A hours] | | |
| Security Tests | [B hours] | | |
| **Total** | **[Total hours]** | | |

---

## Risk Assessment

### High-Risk Areas

Areas that require extra testing attention:

| Risk | Impact | Likelihood | Mitigation | Status |
|------|--------|------------|------------|--------|
| [Risk 1] | High/Med/Low | High/Med/Low | [How to mitigate] | [ ] |
| [Risk 2] | High/Med/Low | High/Med/Low | [How to mitigate] | [ ] |

### Blocking Issues

Issues that would prevent release:

- [ ] [Issue 1 - e.g., Payment processing fails]
- [ ] [Issue 2 - e.g., Data corruption possible]

---

## Test Metrics

### Coverage Goals

- **Code Coverage**: Target [80%] | Minimum [70%]
- **Branch Coverage**: Target [75%] | Minimum [65%]
- **Functional Coverage**: [90% of acceptance criteria]

### Exit Criteria

Release is approved when:
- [ ] All P0 tests pass
- [ ] 90% of P1 tests pass
- [ ] No critical/blocker bugs open
- [ ] Code coverage meets minimum threshold
- [ ] Security tests pass (no high/critical vulnerabilities)
- [ ] Performance tests meet targets
- [ ] Regression tests pass

### Test Results Summary

Will be filled during/after testing:

| Priority | Total | Passed | Failed | Blocked | Pass % |
|----------|-------|--------|--------|---------|--------|
| P0 | | | | | |
| P1 | | | | | |
| P2 | | | | | |
| **Total** | | | | | |

---

## Test Deliverables

- [ ] Test plan (this document)
- [ ] Test cases (detailed scenarios)
- [ ] Test data (valid/invalid examples)
- [ ] Test scripts (automated tests)
- [ ] Test results report
- [ ] Bug reports (if issues found)
- [ ] Coverage report

---

## Sign-off

**Test Plan Approved By**:

- [ ] QA Lead: ________________ Date: _______
- [ ] Engineering Lead: ________________ Date: _______
- [ ] Product Owner: ________________ Date: _______

**Release Approval**:

- [ ] All exit criteria met: [ ] Yes / [ ] No
- [ ] Approved for release: [ ] Yes / [ ] No
- [ ] Approved by: ________________ Date: _______

---

## Notes

[Any additional context, decisions made during testing, or things to remember]

---

**Template Usage Tips**:
- Not every section applies to every feature - remove what's not relevant
- Start with test scope and strategy, then dive into scenarios
- Prioritize tests by risk and impact (P0 → P3)
- Update this document as testing progresses
- Use this as both planning and reporting document
