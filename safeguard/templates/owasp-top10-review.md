# OWASP Top 10 Security Review Template

Systematic audit based on the OWASP Top 10 (2021). Check each category for your application.

## A01: Broken Access Control

**Risk**: Users accessing resources they shouldn't (data breaches, unauthorized actions)

### Checklist
- [ ] Object ownership verified (e.g., can User A access User B's documents?)
- [ ] Authorization checked on every request (server-side, not just UI)
- [ ] No Insecure Direct Object References (IDOR)
  - Test: Can I change `/api/orders/123` to `/api/orders/124` and access someone else's order?
- [ ] File upload paths validated (no path traversal)
  - Test: Can I upload to `../../../../etc/passwd`?
- [ ] Admin endpoints require admin role
  - Test: Can regular users access `/admin/*` endpoints?
- [ ] API authorization enforced (not just web UI)
- [ ] No privilege escalation via parameter manipulation
  - Test: Can I set `?role=admin` to gain admin access?

### Common Vulnerabilities
```javascript
// VULNERABLE: No ownership check
app.get('/api/documents/:id', async (req, res) => {
  const doc = await Document.findById(req.params.id);
  res.json(doc); // Anyone can access any document!
});

// SECURE: Verify ownership
app.get('/api/documents/:id', async (req, res) => {
  const doc = await Document.findOne({
    _id: req.params.id,
    userId: req.user.id // Only return if user owns it
  });
  if (!doc) return res.status(404).json({ error: 'Not found' });
  res.json(doc);
});
```

### Test Cases
- [ ] Attempt to access another user's resources
- [ ] Attempt to access admin endpoints as regular user
- [ ] Modify IDs in URLs to access other objects
- [ ] Check if authorization is enforced on API calls

---

## A02: Cryptographic Failures

**Risk**: Sensitive data exposure (passwords, PII, payment data)

### Checklist
- [ ] Passwords hashed with bcrypt/Argon2 (NOT MD5, SHA1, or plaintext)
- [ ] Sensitive data encrypted at rest (PII, PHI, payment data)
- [ ] Data encrypted in transit (HTTPS/TLS 1.2+)
- [ ] No sensitive data in URLs or logs
- [ ] Encryption keys in secrets manager (not hardcoded)
- [ ] TLS configured properly (no weak ciphers)
- [ ] Database backups encrypted

### Common Vulnerabilities
```python
# VULNERABLE: Weak hashing
import hashlib
password_hash = hashlib.md5(password.encode()).hexdigest()

# SECURE: Proper password hashing
import bcrypt
password_hash = bcrypt.hashpw(password.encode(), bcrypt.gensalt())

# VULNERABLE: Hardcoded key
SECRET_KEY = "my-secret-key-12345"

# SECURE: Environment variable
SECRET_KEY = os.environ.get('SECRET_KEY')

# VULNERABLE: Password in URL
/reset-password?token=abc&new_password=secret123

# SECURE: Password in request body (POST)
POST /reset-password
Body: { "token": "abc", "new_password": "secret123" }
```

### Test Cases
- [ ] Check password storage mechanism (database inspection)
- [ ] Verify HTTPS enforcement (HTTP requests should redirect)
- [ ] Check for sensitive data in logs
- [ ] Review encryption key management

---

## A03: Injection

**Risk**: Attacker executes malicious code/queries (data theft, RCE)

### SQL Injection
- [ ] Parameterized queries used (no string concatenation)
- [ ] ORM used correctly
- [ ] Numeric IDs validated as integers
- [ ] SQL errors don't expose schema

```javascript
// VULNERABLE
const query = `SELECT * FROM users WHERE id = ${req.params.id}`;

// SECURE
const query = 'SELECT * FROM users WHERE id = ?';
db.query(query, [req.params.id]);
```

### NoSQL Injection
- [ ] MongoDB queries safe from injection
- [ ] User input not used directly in queries

```javascript
// VULNERABLE
db.users.find({ username: req.body.username }); // If username is {"$gt": ""}

// SECURE
db.users.find({ username: { $eq: req.body.username } });
```

### Command Injection
- [ ] No user input in shell commands
- [ ] Safer alternatives used (libraries instead of shell)

```python
# VULNERABLE
os.system(f"ping {user_input}")

# SECURE
import subprocess
subprocess.run(['ping', '-c', '4', user_input], capture_output=True)
```

### XSS (Cross-Site Scripting)
- [ ] User input HTML-escaped
- [ ] CSP header configured
- [ ] No `dangerouslySetInnerHTML` (or sanitized)

```javascript
// VULNERABLE
document.getElementById('name').innerHTML = userName;

// SECURE
document.getElementById('name').textContent = userName;
// Or use React/Vue which auto-escapes
```

### Test Cases
- [ ] Try SQL injection: `' OR '1'='1`
- [ ] Try command injection: `; ls -la`
- [ ] Try XSS: `<script>alert('XSS')</script>`
- [ ] Try NoSQL injection: `{"$gt": ""}`

---

## A04: Insecure Design

**Risk**: Fundamental security flaws in architecture/design

### Checklist
- [ ] Threat model exists for sensitive features
- [ ] Rate limiting on authentication endpoints
- [ ] Account lockout after N failed attempts
- [ ] Protection against automated attacks (CAPTCHA, bot detection)
- [ ] Business logic validated (can't skip steps)
- [ ] Race conditions considered (especially for payments)
- [ ] Defense in depth (multiple security layers)

### Business Logic Flaws
```javascript
// VULNERABLE: No rate limiting
app.post('/login', async (req, res) => {
  // Unlimited login attempts - brute force attack!
});

// SECURE: Rate limiting
const rateLimit = require('express-rate-limit');
const loginLimiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 5 // limit each IP to 5 requests per windowMs
});
app.post('/login', loginLimiter, async (req, res) => { ... });

// VULNERABLE: Race condition in payment
async function processPayment(userId, amount) {
  const balance = await getBalance(userId);
  if (balance >= amount) {
    await deductBalance(userId, amount);
    await addToRecipient(recipientId, amount);
  }
}
// Two concurrent requests could deduct balance twice!

// SECURE: Use database transaction
async function processPayment(userId, amount) {
  await db.transaction(async (trx) => {
    const balance = await getBalance(userId, trx);
    if (balance >= amount) {
      await deductBalance(userId, amount, trx);
      await addToRecipient(recipientId, amount, trx);
    }
  });
}
```

### Test Cases
- [ ] Attempt brute force attack (login, password reset)
- [ ] Test for race conditions (concurrent requests)
- [ ] Try to bypass payment/verification steps
- [ ] Check for account enumeration (do error messages reveal if username exists?)

---

## A05: Security Misconfiguration

**Risk**: Attackers exploit default/misconfigured settings

### Checklist
- [ ] Debug mode disabled in production
- [ ] Default credentials changed
- [ ] Unnecessary features/ports disabled
- [ ] Security headers configured (CSP, HSTS, X-Frame-Options)
- [ ] Directory listing disabled
- [ ] Verbose error messages disabled in production
- [ ] CORS not wildcard (`*`)
- [ ] Admin interfaces secured/disabled

### Security Headers
```nginx
# Required security headers
Content-Security-Policy: default-src 'self'; script-src 'self' 'unsafe-inline'
Strict-Transport-Security: max-age=31536000; includeSubDomains
X-Content-Type-Options: nosniff
X-Frame-Options: DENY
Referrer-Policy: strict-origin-when-cross-origin
Permissions-Policy: geolocation=(), microphone=(), camera=()
```

### Common Misconfigurations
```javascript
// VULNERABLE: Permissive CORS
app.use(cors({ origin: '*', credentials: true }));

// SECURE: Restrictive CORS
app.use(cors({
  origin: 'https://yourdomain.com',
  credentials: true
}));

// VULNERABLE: Debug mode in production
app.use(express.errorHandler({ dumpExceptions: true, showStack: true }));

// SECURE: Generic errors in production
if (process.env.NODE_ENV === 'production') {
  app.use((err, req, res, next) => {
    res.status(500).json({ error: 'Internal server error' });
  });
}
```

### Test Cases
- [ ] Check security headers (use securityheaders.com)
- [ ] Attempt to access admin interfaces
- [ ] Check for directory listing
- [ ] Review error messages for information leakage

---

## A06: Vulnerable and Outdated Components

**Risk**: Attackers exploit known CVEs in dependencies

### Checklist
- [ ] Dependencies up to date
- [ ] No known CVEs in dependencies
- [ ] Automated dependency scanning enabled
- [ ] Minimal dependencies (only what's needed)
- [ ] Dependencies from trusted sources

### Commands to Run
```bash
# JavaScript
npm audit
npm audit fix

# Python
pip-audit
pip install --upgrade pip-audit
pip-audit --fix

# Ruby
bundle audit
bundle update --conservative

# Go
go list -m all | nancy sleuth
```

### Test Cases
- [ ] Run dependency scanner
- [ ] Check GitHub Security Advisories
- [ ] Review outdated packages
- [ ] Check for known CVEs in current versions

---

## A07: Identification and Authentication Failures

**Risk**: Attackers gain unauthorized access to accounts

### Checklist
- [ ] Strong password requirements (length, complexity)
- [ ] Common passwords blocked
- [ ] MFA available for sensitive operations
- [ ] Session IDs cryptographically random
- [ ] Sessions invalidated on logout
- [ ] Session timeouts configured
- [ ] Password reset flows secure (time-limited tokens)
- [ ] No credential stuffing protection (rate limiting)

### Common Vulnerabilities
```javascript
// VULNERABLE: Weak password requirements
if (password.length < 6) { ... }

// SECURE: Strong password requirements
if (password.length < 12 ||
    !/[A-Z]/.test(password) ||
    !/[a-z]/.test(password) ||
    !/[0-9]/.test(password)) {
  throw new Error('Password must be 12+ chars with upper, lower, and number');
}

// VULNERABLE: Predictable session ID
sessionId = `${userId}_${Date.now()}`;

// SECURE: Cryptographically random session ID
const crypto = require('crypto');
sessionId = crypto.randomBytes(32).toString('hex');

// VULNERABLE: Account enumeration
if (!user) {
  return res.status(401).send("Username not found");
} else if (!validPassword) {
  return res.status(401).send("Invalid password");
}

// SECURE: Generic error message
if (!user || !validPassword) {
  return res.status(401).send("Invalid username or password");
}
```

### Test Cases
- [ ] Attempt to use weak passwords
- [ ] Check session randomness
- [ ] Verify session invalidation on logout
- [ ] Test password reset flow security

---

## A08: Software and Data Integrity Failures

**Risk**: Unauthorized code execution via insecure updates/deserialization

### Checklist
- [ ] CI/CD pipeline secured
- [ ] Code signing and verification
- [ ] Auto-updates verified for integrity
- [ ] Insecure deserialization avoided
- [ ] Integrity checks on critical data

### Common Vulnerabilities
```python
# VULNERABLE: Insecure deserialization
import pickle
user_data = pickle.loads(untrusted_input) # RCE!

# SECURE: Use JSON instead
import json
user_data = json.loads(untrusted_input)

# VULNERABLE: No integrity check
download_file(url) # Could be MITM'd

# SECURE: Verify signature/hash
download_file(url)
verify_signature(file, expected_hash)
```

### Test Cases
- [ ] Review deserialization usage
- [ ] Check for auto-update mechanisms
- [ ] Verify integrity checks on downloads
- [ ] Review CI/CD security

---

## A09: Security Logging and Monitoring Failures

**Risk**: Breaches go undetected, no audit trail

### Checklist
- [ ] Failed login attempts logged
- [ ] Successful logins logged (especially new devices)
- [ ] Authorization failures logged
- [ ] Administrative actions logged
- [ ] High-value transactions logged
- [ ] Logs protected from tampering
- [ ] Sensitive data NOT in logs (passwords, tokens, PII)
- [ ] Alerts for suspicious patterns

### What to Log
```javascript
// Log failed login
logger.warn('Failed login attempt', {
  ip: req.ip,
  username: req.body.username, // OK to log username
  timestamp: new Date(),
  userAgent: req.headers['user-agent']
});

// DO NOT log passwords!
// BAD: logger.info(`Login: ${username} / ${password}`);
```

### What NOT to Log
- Passwords (plaintext or hashed)
- Session tokens or API keys
- Credit card numbers or CVV
- Full SSNs or other sensitive PII

### Test Cases
- [ ] Review log files for sensitive data
- [ ] Verify security events are logged
- [ ] Check log retention and protection
- [ ] Test alerting for suspicious activity

---

## A10: Server-Side Request Forgery (SSRF)

**Risk**: Attacker accesses internal systems via your server

### Checklist
- [ ] User-provided URLs validated/whitelisted
- [ ] Internal/private IPs blocked (localhost, 10.0.0.0/8, 169.254.0.0/16)
- [ ] Metadata service IPs blocked (169.254.169.254 in AWS)
- [ ] URL redirects validated
- [ ] DNS rebinding protection

### Common Vulnerabilities
```javascript
// VULNERABLE: Unvalidated URL fetching
app.post('/fetch', async (req, res) => {
  const data = await fetch(req.body.url); // Can access internal services!
  res.send(data);
});

// SECURE: Whitelist validation
const ALLOWED_DOMAINS = ['api.example.com', 'cdn.example.com'];

app.post('/fetch', async (req, res) => {
  const url = new URL(req.body.url);

  // Block private IPs
  if (url.hostname === 'localhost' ||
      url.hostname.startsWith('127.') ||
      url.hostname.startsWith('10.') ||
      url.hostname.startsWith('192.168.') ||
      url.hostname === '169.254.169.254') {
    return res.status(400).send('Invalid URL');
  }

  // Whitelist domains
  if (!ALLOWED_DOMAINS.includes(url.hostname)) {
    return res.status(400).send('Domain not allowed');
  }

  const data = await fetch(url.toString());
  res.send(data);
});
```

### Test Cases
- [ ] Try to access `http://localhost:6379` (Redis)
- [ ] Try to access `http://169.254.169.254/latest/meta-data/` (AWS metadata)
- [ ] Try to access internal IP ranges
- [ ] Test URL validation bypasses

---

## Review Summary

### Findings by Severity
- **Critical**: ___
- **High**: ___
- **Medium**: ___
- **Low**: ___

### Top Risks Identified
1.
2.
3.

### Recommended Actions
1. **Immediate** (Critical/High):
   -
2. **Near-term** (Medium):
   -
3. **Backlog** (Low):
   -

### Sign-Off
- Reviewed by: _________________
- Date: _________
- Status: ☐ Pass ☐ Pass with exceptions ☐ Fail

---

**Next Steps:**
- Address critical and high findings before deployment
- Document accepted risks with justification
- Re-test after fixes implemented
- Schedule next review (quarterly recommended)
