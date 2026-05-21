# Security Review Checklist

Use this checklist for pre-deployment security reviews. Check each item systematically.

## Authentication & Authorization

### Authentication
- [ ] Passwords hashed with bcrypt/Argon2 (not MD5/SHA1)
- [ ] Password minimum complexity enforced (length, character types)
- [ ] Common passwords blocked (check against known weak password lists)
- [ ] Failed login attempts rate-limited (prevent brute force)
- [ ] Account lockout after N failed attempts
- [ ] Password reset tokens are time-limited (15-30 minutes)
- [ ] Password reset tokens are single-use
- [ ] Session IDs are cryptographically random
- [ ] Sessions invalidated on logout
- [ ] Sessions invalidated on password change
- [ ] MFA available for sensitive operations
- [ ] "Remember me" uses separate token (not session ID)
- [ ] No credentials in URLs or logs

### Authorization
- [ ] Authorization checked on every request (server-side)
- [ ] Object ownership verified (no IDOR vulnerabilities)
- [ ] Role/permission checks enforce least privilege
- [ ] Admin endpoints require admin role
- [ ] No client-side only authorization checks
- [ ] API endpoints protected with authentication
- [ ] File upload paths validated (no path traversal)

### JWT (if applicable)
- [ ] Signature is verified on every request
- [ ] Strong algorithm used (RS256, not HS256 with shared secret)
- [ ] Token has expiration (`exp` claim)
- [ ] No sensitive data in JWT payload (it's readable!)
- [ ] 'none' algorithm rejected
- [ ] Token validated before trusting claims

## Input Validation & Injection

### SQL Injection
- [ ] Parameterized queries used (no string concatenation)
- [ ] ORM used correctly (not bypassed with raw SQL)
- [ ] User input never directly in SQL queries
- [ ] Numeric IDs validated as integers
- [ ] SQL errors don't leak schema information

### XSS (Cross-Site Scripting)
- [ ] User input HTML-escaped before rendering
- [ ] Content Security Policy (CSP) header configured
- [ ] `dangerouslySetInnerHTML` avoided (or sanitized with DOMPurify)
- [ ] Markdown/rich text sanitized before rendering
- [ ] Third-party scripts loaded from trusted sources only
- [ ] No user input in `<script>` tags

### Command Injection
- [ ] No user input in shell commands
- [ ] If shell commands necessary, input strictly validated/escaped
- [ ] Safer alternatives used (e.g., libraries instead of shell commands)

### Other Injection
- [ ] NoSQL queries safe from injection (MongoDB, etc.)
- [ ] LDAP queries parameterized
- [ ] XML external entity (XXE) attacks prevented
- [ ] Template injection prevented (Jinja2, Handlebars, etc.)

### CSRF (Cross-Site Request Forgery)
- [ ] CSRF tokens used for state-changing operations
- [ ] SameSite cookie attribute set (Strict or Lax)
- [ ] Double-submit cookie pattern used (if applicable)

### SSRF (Server-Side Request Forgery)
- [ ] User-provided URLs validated against whitelist
- [ ] Internal/private IPs blocked (localhost, 10.0.0.0/8, 169.254.0.0/16)
- [ ] Metadata service IPs blocked (169.254.169.254)
- [ ] URL redirects validated

## Data Protection

### Encryption
- [ ] Sensitive data encrypted at rest (PII, PHI, payment data)
- [ ] Data encrypted in transit (HTTPS/TLS 1.2+)
- [ ] Strong encryption algorithms (AES-256, not DES/3DES)
- [ ] Encryption keys stored in secrets manager (not in code)
- [ ] Encryption keys rotated regularly
- [ ] Database backups encrypted

### PII/Sensitive Data
- [ ] PII minimized (collect only what's necessary)
- [ ] PII not in logs, error messages, or URLs
- [ ] PII access logged (audit trail)
- [ ] Data retention policy implemented
- [ ] Users can export their data (data portability)
- [ ] Users can delete their data (right to be forgotten)
- [ ] Consent obtained before collecting PII
- [ ] Privacy policy accessible

### Secrets Management
- [ ] No secrets in source code
- [ ] No secrets in version control history
- [ ] Environment variables used for configuration
- [ ] Secrets in secrets manager (AWS Secrets Manager, HashiCorp Vault)
- [ ] Different secrets for dev/staging/production
- [ ] API keys scoped to minimum necessary permissions
- [ ] Process for rotating compromised secrets

## API Security

### Input Validation
- [ ] Input validated against strict schema (server-side)
- [ ] Data types enforced
- [ ] String lengths limited
- [ ] Numeric ranges validated
- [ ] Allowed values whitelisted
- [ ] File upload size limited
- [ ] File upload types validated (whitelist, not blacklist)

### Rate Limiting
- [ ] Rate limiting on authentication endpoints
- [ ] Rate limiting on sensitive operations (password reset, etc.)
- [ ] Rate limiting on resource-intensive endpoints
- [ ] Rate limiting per user and per IP
- [ ] Bulk operations protected from abuse

### API Design
- [ ] Pagination enforced (no unbounded queries)
- [ ] Response size limited
- [ ] Authentication required for non-public endpoints
- [ ] Proper HTTP methods used (GET for read, POST/PUT/DELETE for modify)
- [ ] CORS configured restrictively (not wildcard `*`)
- [ ] API versioning implemented

### Error Handling
- [ ] Errors don't leak sensitive information
- [ ] Stack traces disabled in production
- [ ] Generic error messages to users
- [ ] Detailed errors logged (but not shown to users)

## Infrastructure & Configuration

### HTTPS/TLS
- [ ] HTTPS enforced everywhere
- [ ] HTTP redirects to HTTPS
- [ ] HSTS header configured (`Strict-Transport-Security`)
- [ ] Valid TLS certificate from trusted CA
- [ ] TLS 1.2+ required (1.0 and 1.1 disabled)
- [ ] No mixed content (HTTP resources on HTTPS pages)

### Security Headers
- [ ] `Content-Security-Policy` configured
- [ ] `X-Content-Type-Options: nosniff`
- [ ] `X-Frame-Options: DENY` or `SAMEORIGIN`
- [ ] `Referrer-Policy: strict-origin-when-cross-origin`
- [ ] `Permissions-Policy` configured (disable unnecessary features)
- [ ] `Strict-Transport-Security` with long max-age

### Configuration
- [ ] Debug mode disabled in production
- [ ] Verbose error messages disabled in production
- [ ] Directory listing disabled
- [ ] Default credentials changed
- [ ] Unnecessary features/services disabled
- [ ] Admin interfaces behind authentication
- [ ] Admin interfaces IP-whitelisted or VPN-only

### Dependencies
- [ ] Dependencies up to date
- [ ] No known CVEs in dependencies (run `npm audit`, `pip-audit`, etc.)
- [ ] Automated dependency scanning enabled (Dependabot, Snyk)
- [ ] Minimal dependencies (only what's needed)
- [ ] Dependencies from trusted sources

## Logging & Monitoring

### Security Logging
- [ ] Failed login attempts logged (with IP, timestamp)
- [ ] Successful logins logged (especially from new devices/locations)
- [ ] Authorization failures logged
- [ ] Administrative actions logged (user creation, permission changes)
- [ ] Data access/modification logged for sensitive records
- [ ] Input validation failures logged (potential attacks)

### What NOT to Log
- [ ] Passwords (plaintext or hashed)
- [ ] Session tokens or API keys
- [ ] Credit card numbers or CVV
- [ ] Full PII (consider pseudonymization)

### Monitoring
- [ ] Logs centralized (not just local files)
- [ ] Logs protected from tampering
- [ ] Logs retained appropriately (compliance requirements)
- [ ] Alerts configured for suspicious patterns
- [ ] Incident response plan documented

## Database Security

- [ ] Database user has minimal privileges (not root/admin)
- [ ] Separate read and write database users (if applicable)
- [ ] Database accessible only from application servers (not public)
- [ ] Database connection strings in environment variables
- [ ] Database backups encrypted
- [ ] Soft delete for sensitive data (not hard delete)
- [ ] Database audit logging enabled

## Frontend Security

### Client-Side Storage
- [ ] No sensitive data in localStorage/sessionStorage
- [ ] No sensitive data in cookies (or HttpOnly/Secure flags set)
- [ ] Auth tokens in HttpOnly cookies (not accessible to JavaScript)

### Cookies
- [ ] `HttpOnly` flag set (prevent XSS access)
- [ ] `Secure` flag set (HTTPS only)
- [ ] `SameSite` attribute set (Strict or Lax)
- [ ] Appropriate expiration set

### Third-Party Resources
- [ ] Third-party scripts from trusted sources only
- [ ] Subresource Integrity (SRI) for CDN resources
- [ ] CSP configured to restrict script sources

## Business Logic

- [ ] No race conditions in critical operations (payments, transfers)
- [ ] Idempotency for critical operations (prevent double-charging)
- [ ] Price/amount validation server-side (not client-side only)
- [ ] Quantity limits enforced (prevent integer overflow)
- [ ] No negative values allowed where inappropriate
- [ ] State transitions validated (can't skip steps)

## Testing & Deployment

### Testing
- [ ] Security test cases written
- [ ] Penetration testing performed (if high-risk)
- [ ] Security scanning in CI/CD pipeline (SAST)
- [ ] Dependency vulnerability scanning automated

### Deployment
- [ ] Secrets rotated before production deploy
- [ ] Environment-specific configurations (dev/staging/prod)
- [ ] Rollback plan documented
- [ ] Feature flags for risky features
- [ ] Gradual rollout (canary deployment) for high-risk changes

## Compliance (if applicable)

### GDPR
- [ ] Privacy policy accessible
- [ ] Cookie consent for non-essential cookies
- [ ] Data export functionality
- [ ] Account deletion functionality
- [ ] Data retention policy
- [ ] Audit logs for data access

### HIPAA
- [ ] PHI encrypted at rest and in transit
- [ ] Audit logs for all PHI access
- [ ] Session timeouts (15 minutes recommended)
- [ ] MFA for privileged access
- [ ] Business Associate Agreements with vendors

### PCI-DSS
- [ ] Use payment processor (Stripe, PayPal) - don't handle raw cards
- [ ] Never log card numbers
- [ ] Truncate PANs in UI (last 4 digits only)
- [ ] Tokenization used
- [ ] No card data in URLs or error messages

### SOC 2
- [ ] Access controls (RBAC, least privilege)
- [ ] Change management (code review, testing)
- [ ] Monitoring and incident response
- [ ] Encryption (at rest and in transit)
- [ ] Vendor management
- [ ] Business continuity plan

## Sign-Off

- [ ] Security review completed
- [ ] Critical findings addressed
- [ ] High findings addressed or accepted risk documented
- [ ] Compliance requirements verified
- [ ] Reviewed by: _________________ Date: _________

---

**Notes:**
- Not all items apply to every project. Adjust based on your application type and risk profile.
- Document exceptions with justification.
- Re-run this checklist for major changes or before each production deployment.
