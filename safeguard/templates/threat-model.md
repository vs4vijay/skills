# Threat Modeling Template

Use this template to perform structured threat analysis for critical features using the STRIDE methodology.

---

## Feature Overview

**Feature Name**: _______________

**Description**: Brief description of what the feature does

**Criticality**: ☐ Critical ☐ High ☐ Medium ☐ Low

**Why Critical**: (e.g., handles payments, processes PII, authentication, etc.)

---

## Assets

What sensitive resources does this feature handle?

- [ ] User credentials (passwords, tokens)
- [ ] PII (names, emails, addresses, etc.)
- [ ] PHI (health information)
- [ ] Payment data (credit cards, bank accounts)
- [ ] Financial data (balances, transactions)
- [ ] Business secrets (API keys, proprietary data)
- [ ] User-generated content
- [ ] Other: _______________

---

## Trust Boundaries

Identify trust boundaries (where data crosses security zones):

1. **User <-> Frontend**: User input to web/mobile app
2. **Frontend <-> Backend API**: Client-to-server communication
3. **Backend <-> Database**: Application to data store
4. **Backend <-> External Services**: Third-party API calls
5. **Other**: _______________

---

## Data Flow Diagram

Sketch or describe the data flow:

```
[User] --> [Frontend] --> [API Gateway] --> [Auth Service] --> [Database]
                              |
                              v
                        [External Payment API]
```

For each component:
- What data does it receive?
- What data does it store?
- What data does it transmit?
- What privileges does it have?

---

## STRIDE Threat Analysis

For each trust boundary and component, analyze using STRIDE:

### S - Spoofing (Impersonation)

**Question**: Can an attacker impersonate a legitimate user, system, or component?

**Threats**:
- Can attacker submit requests as another user?
- Can attacker fake authentication tokens?
- Can attacker spoof email/SMS for password reset?
- Can attacker impersonate an external service?

**Example**:
- **Threat**: Attacker steals JWT token from localStorage via XSS
- **Impact**: High - Full account takeover
- **Likelihood**: Medium - Requires XSS vulnerability
- **Mitigation**: Store JWT in HttpOnly cookie, implement CSP header

**Your Analysis**:
| Threat | Impact | Likelihood | Mitigation |
|--------|--------|------------|------------|
| | | | |

---

### T - Tampering (Modification)

**Question**: Can an attacker modify data in transit or at rest?

**Threats**:
- Can attacker modify request parameters (price, quantity, user ID)?
- Can attacker modify data in database?
- Can attacker tamper with client-side code?
- Can attacker perform MITM (man-in-the-middle) attack?

**Example**:
- **Threat**: Attacker changes `price` parameter from $100 to $1 in checkout request
- **Impact**: Critical - Financial loss
- **Likelihood**: High - Easy to test with browser dev tools
- **Mitigation**: Validate price server-side against product catalog, never trust client

**Your Analysis**:
| Threat | Impact | Likelihood | Mitigation |
|--------|--------|------------|------------|
| | | | |

---

### R - Repudiation (Denial of Action)

**Question**: Can an attacker deny performing an action?

**Threats**:
- Can user claim they didn't make a purchase?
- Can user claim they didn't change settings?
- Can user claim they didn't access sensitive data?
- Can attacker delete audit logs?

**Example**:
- **Threat**: User disputes a legitimate purchase, claims card was stolen
- **Impact**: Medium - Financial dispute, chargeback
- **Likelihood**: Medium - Occasional fraudulent disputes
- **Mitigation**: Email confirmations, order history, audit logs with IP/device, require re-auth for high-value purchases

**Your Analysis**:
| Threat | Impact | Likelihood | Mitigation |
|--------|--------|------------|------------|
| | | | |

---

### I - Information Disclosure (Data Leakage)

**Question**: Can an attacker access data they shouldn't see?

**Threats**:
- Can attacker access another user's data (IDOR)?
- Are error messages leaking sensitive information?
- Is data exposed in logs, URLs, or client-side code?
- Can attacker enumerate valid usernames/emails?
- Is sensitive data transmitted over unencrypted channels?

**Example**:
- **Threat**: API endpoint `/api/orders/123` doesn't verify ownership, allows accessing any order by changing ID
- **Impact**: High - PII and purchase history exposed
- **Likelihood**: High - Common IDOR vulnerability
- **Mitigation**: Verify `order.userId == req.user.id` before returning data

**Your Analysis**:
| Threat | Impact | Likelihood | Mitigation |
|--------|--------|------------|------------|
| | | | |

---

### D - Denial of Service (Availability)

**Question**: Can an attacker make the system unavailable?

**Threats**:
- Can attacker overwhelm server with requests (DDoS)?
- Can attacker trigger resource-intensive operations (algorithmic complexity attacks)?
- Can attacker exhaust storage (e.g., unlimited file uploads)?
- Can attacker lock accounts (triggering account lockout repeatedly)?
- Can attacker cause database deadlocks?

**Example**:
- **Threat**: Attacker submits 1M search requests per second, overwhelming database
- **Impact**: High - Service unavailable for all users
- **Likelihood**: Medium - Requires botnet or amplification
- **Mitigation**: Rate limiting (100 requests/minute per IP), CAPTCHA for suspicious patterns, CDN/DDoS protection

**Your Analysis**:
| Threat | Impact | Likelihood | Mitigation |
|--------|--------|------------|------------|
| | | | |

---

### E - Elevation of Privilege (Unauthorized Access)

**Question**: Can an attacker gain higher privileges than intended?

**Threats**:
- Can regular user access admin functions?
- Can attacker escalate from one user to another?
- Can attacker bypass authorization checks?
- Can attacker exploit race conditions for privilege escalation?
- Can attacker manipulate roles/permissions?

**Example**:
- **Threat**: User modifies `isAdmin` parameter in profile update request to gain admin access
- **Impact**: Critical - Full system compromise
- **Likelihood**: Low - Requires poor authorization implementation
- **Mitigation**: Never trust client-provided role/permission, validate server-side, use signed tokens

**Your Analysis**:
| Threat | Impact | Likelihood | Mitigation |
|--------|--------|------------|------------|
| | | | |

---

## Attack Scenarios

Describe realistic attack scenarios (step-by-step):

### Scenario 1: [Attack Name]
**Attacker Goal**: What does the attacker want to achieve?

**Steps**:
1. Attacker does X
2. Attacker then does Y
3. Attacker gains access to Z

**Impact**: High/Medium/Low - Description of damage

**Current Mitigations**: What protects against this now?

**Gaps**: What's missing?

**Recommendations**: What should be implemented?

---

### Scenario 2: [Attack Name]
(Repeat for additional scenarios)

---

## Risk Matrix

Prioritize threats based on likelihood and impact:

| Risk Level | Impact | Likelihood | Example |
|------------|--------|------------|---------|
| Critical | High | High | SQL injection in login |
| High | High | Medium | IDOR in API endpoints |
| High | Medium | High | Missing rate limiting |
| Medium | High | Low | Admin panel exposed (but requires auth) |
| Medium | Medium | Medium | Missing CSRF token |
| Low | Low | Medium | Verbose error messages |

### Your Risk Assessment

| Threat | Impact | Likelihood | Risk Level | Priority |
|--------|--------|------------|------------|----------|
| | | | | |

---

## Security Controls

### Existing Controls
What security measures are already in place?

- [ ] Authentication (method: __________)
- [ ] Authorization (method: __________)
- [ ] Input validation
- [ ] Output encoding
- [ ] Encryption at rest
- [ ] Encryption in transit (HTTPS)
- [ ] Rate limiting
- [ ] CSRF protection
- [ ] XSS protection (CSP, escaping)
- [ ] SQL injection protection (parameterized queries)
- [ ] Audit logging
- [ ] Other: __________

### Recommended Additional Controls

Based on threat analysis, what should be added?

1. **High Priority** (Fix before shipping):
   -
   -
   -

2. **Medium Priority** (Fix in next sprint):
   -
   -
   -

3. **Low Priority** (Backlog):
   -
   -
   -

---

## Test Cases

Security test cases to add based on threat model:

### Authentication Tests
- [ ] Test with invalid credentials
- [ ] Test account lockout after N failed attempts
- [ ] Test session expiration
- [ ] Test token validation

### Authorization Tests
- [ ] Test accessing other user's resources (IDOR)
- [ ] Test accessing admin endpoints as regular user
- [ ] Test privilege escalation attempts

### Input Validation Tests
- [ ] Test SQL injection: `' OR '1'='1`
- [ ] Test XSS: `<script>alert('XSS')</script>`
- [ ] Test command injection: `; ls -la`
- [ ] Test path traversal: `../../etc/passwd`

### Business Logic Tests
- [ ] Test negative amounts/quantities
- [ ] Test race conditions (concurrent requests)
- [ ] Test state manipulation (skipping steps)

### DoS Tests
- [ ] Test rate limiting (exceed limits)
- [ ] Test resource exhaustion (large files, deep recursion)

---

## Security Requirements

Formalize security requirements based on threat model:

### Functional Requirements
- **Auth-1**: Users must authenticate with username/password or OAuth
- **Auth-2**: Sessions must expire after 30 minutes of inactivity
- **Authz-1**: Users can only access their own resources
- **Input-1**: All user input must be validated against schema
- **Encrypt-1**: PII must be encrypted at rest using AES-256
- (Add more based on your analysis)

### Non-Functional Requirements
- **Perf-1**: System must handle 1000 requests/second
- **Avail-1**: System must have 99.9% uptime
- **Audit-1**: All security events must be logged for 1 year

---

## Compliance Considerations

Does this feature need to comply with regulations?

- [ ] **GDPR**: Handling EU resident data?
  - Consent required? ☐ Yes ☐ No
  - Data export required? ☐ Yes ☐ No
  - Data deletion required? ☐ Yes ☐ No

- [ ] **HIPAA**: Handling PHI?
  - Encryption required? ☐ Yes ☐ No
  - Audit logging required? ☐ Yes ☐ No
  - BAAs required? ☐ Yes ☐ No

- [ ] **PCI-DSS**: Handling payment cards?
  - Using payment processor? ☐ Yes ☐ No
  - Tokenization required? ☐ Yes ☐ No
  - Never store CVV? ☐ Yes ☐ No

- [ ] **SOC 2**: Service provider?
  - Access controls? ☐ Yes ☐ No
  - Change management? ☐ Yes ☐ No
  - Monitoring? ☐ Yes ☐ No

---

## Review and Sign-Off

**Threat Model Completed By**: _______________
**Date**: _______________

**Reviewed By**: _______________
**Date**: _______________

**Security Approval**: ☐ Approved ☐ Approved with conditions ☐ Not approved

**Conditions/Comments**:

---

## Revision History

| Version | Date | Changes | Author |
|---------|------|---------|--------|
| 1.0 | | Initial threat model | |
| | | | |

---

## Example: Payment Processing Feature

Here's a filled-out example for reference:

**Feature Name**: Credit Card Payment Processing

**Description**: Accept credit card payments for subscription upgrades

**Criticality**: Critical - Handles payment data and financial transactions

**Assets**:
- Credit card numbers (PAN)
- Customer PII (name, address)
- Transaction amounts
- Payment history

**Trust Boundaries**:
1. User -> Frontend (card input)
2. Frontend -> Backend API (payment request)
3. Backend -> Stripe API (payment processing)
4. Backend -> Database (order storage)

**STRIDE Analysis**:

**Spoofing**:
- Threat: Attacker submits payment as another user
- Impact: High - Unauthorized charge
- Likelihood: Medium - Requires stolen session
- Mitigation: Require re-authentication for payments, verify user owns payment method

**Tampering**:
- Threat: Attacker modifies payment amount from $100 to $1
- Impact: Critical - Financial loss
- Likelihood: High - Easy to modify client-side
- Mitigation: Calculate amount server-side based on product catalog, never trust client amount

**Repudiation**:
- Threat: User claims they didn't authorize charge
- Impact: Medium - Chargeback fee
- Likelihood: Medium - Fraudulent disputes happen
- Mitigation: Email confirmation, require re-auth, log IP/device, save transaction details

**Information Disclosure**:
- Threat: Card numbers leaked in logs or error messages
- Impact: Critical - PCI-DSS violation, fines, reputational damage
- Likelihood: Low - If following best practices
- Mitigation: Use Stripe (never see raw card data), tokenization, never log card numbers

**Denial of Service**:
- Threat: Attacker floods payment endpoint, causing downtime
- Impact: High - Revenue loss, customer frustration
- Likelihood: Medium - Common target
- Mitigation: Rate limiting (5 payment attempts/hour per user), CAPTCHA, DDoS protection

**Elevation of Privilege**:
- Threat: User upgrades to premium plan without paying
- Impact: High - Revenue loss
- Likelihood: Low - Requires business logic flaw
- Mitigation: Verify payment confirmation before granting access, idempotency keys

**Recommended Controls**:
1. Use Stripe (PCI-DSS scope reduction) ✅
2. Never handle raw card data ✅
3. Require re-authentication for payments
4. Rate limiting (5 attempts/hour)
5. Email confirmation for all charges
6. Audit logging (transaction ID, user, amount, timestamp)
7. Idempotency keys (prevent double-charging)

**Security Requirements**:
- Pay-1: Must use PCI-compliant payment processor
- Pay-2: Must never log credit card numbers
- Pay-3: Must verify payment confirmation before granting access
- Pay-4: Must send email confirmation for all charges
- Pay-5: Must rate-limit payment attempts (5/hour per user)

---

Use this template to thoroughly analyze security risks before implementing critical features!
