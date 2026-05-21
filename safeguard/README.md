# Safeguard - Security & Compliance Auditor

A Claude Code skill that acts as your personal security engineer, proactively reviewing code for vulnerabilities and compliance issues before shipping.

## What Does Safeguard Do?

Safeguard performs comprehensive security audits of your codebase, checking for:

- **OWASP Top 10 vulnerabilities** (SQL injection, XSS, broken authentication, etc.)
- **Authentication & authorization flaws** (privilege escalation, session management)
- **Data protection issues** (PII leaks, weak encryption, exposed secrets)
- **API security gaps** (missing rate limiting, input validation)
- **Compliance violations** (GDPR, HIPAA, PCI-DSS, SOC 2)
- **Infrastructure misconfigurations** (insecure headers, exposed endpoints)
- **Dependency vulnerabilities** (outdated packages with known CVEs)

## When to Use Safeguard

**Activate this skill when:**

- Reviewing PRs before merging (especially for sensitive features)
- Before deploying to production
- When working with authentication, payments, or PII
- Adding new API endpoints
- Integrating third-party services
- You need compliance verification (GDPR, HIPAA, etc.)

**Common activation phrases:**
```
/safeguard
security review this PR
check for vulnerabilities
audit security before deploy
is this secure?
compliance check for GDPR
```

## What You'll Get

A structured security report including:

1. **Executive Summary**: Overall risk level and recommendation (ship / fix / don't ship)
2. **Findings by Severity**: Critical, High, Medium, Low issues with:
   - Clear explanation of the risk
   - Exact code location
   - Proof-of-concept code snippet
   - Step-by-step remediation guidance
3. **Compliance Gaps**: Violations of GDPR, HIPAA, PCI-DSS, SOC 2
4. **Security Enhancements**: Optional improvements for defense-in-depth
5. **Testing Recommendations**: Security test cases and tool suggestions

## Example Output

```
Executive Summary:
- Overall Risk Level: High
- Total Findings: 1 Critical, 2 High, 3 Medium, 1 Low
- Recommendation: Fix Critical & High before shipping

Critical Findings:

Finding 1: SQL Injection in User Search
- Risk: Attacker can execute arbitrary SQL queries, potentially dumping entire database
- Location: api/users.js:45
- Evidence:
  const query = `SELECT * FROM users WHERE username = '${req.body.username}'`;
- Remediation:
  // Use parameterized query
  const query = 'SELECT * FROM users WHERE username = ?';
  const results = await db.query(query, [req.body.username]);
- References: https://owasp.org/www-community/attacks/SQL_Injection
```

## Security Categories Covered

### OWASP Top 10 (2021)
- A01: Broken Access Control
- A02: Cryptographic Failures
- A03: Injection
- A04: Insecure Design
- A05: Security Misconfiguration
- A06: Vulnerable and Outdated Components
- A07: Identification and Authentication Failures
- A08: Software and Data Integrity Failures
- A09: Security Logging and Monitoring Failures
- A10: Server-Side Request Forgery (SSRF)

### Authentication & Authorization
- Password storage (hashing algorithms, salt)
- Session management (expiration, invalidation)
- JWT implementation (signature verification, algorithm selection)
- OAuth flows (state parameter, PKCE)
- Role-based access control (RBAC)
- Privilege escalation prevention

### Data Protection
- Encryption at rest and in transit
- PII handling (GDPR compliance)
- Secrets management (environment variables, key rotation)
- Data minimization and retention
- Secure backups

### API Security
- Input validation (type checking, sanitization)
- Rate limiting (brute force prevention)
- CORS configuration
- Authentication and authorization
- Error handling (no information leakage)

### Compliance Frameworks
- **GDPR**: Data subject rights, consent management, breach notification
- **HIPAA**: PHI protection, audit trails, encryption requirements
- **PCI-DSS**: Cardholder data protection, tokenization
- **SOC 2**: Security, availability, confidentiality controls

## Recommended Tools

Safeguard will suggest integrating these security tools:

**Dependency Scanning:**
- `npm audit` (JavaScript)
- `pip-audit` (Python)
- `bundle audit` (Ruby)
- Dependabot (GitHub)

**Static Analysis (SAST):**
- ESLint with security plugins
- Bandit (Python)
- Brakeman (Rails)
- SonarQube
- Semgrep

**Secrets Detection:**
- git-secrets
- truffleHog
- GitHub Secret Scanning

**Dynamic Analysis (DAST):**
- OWASP ZAP
- Burp Suite

**Container Security:**
- docker scan / Snyk
- Trivy

## Examples

See `examples/security-review-examples.md` for real-world security reviews covering:
- SQL injection in search functionality
- XSS in user profiles
- Authentication bypass in API
- PII leakage in logs
- Insecure payment processing
- GDPR compliance violations

## Templates

Use the security checklists in `templates/` for different scenarios:

- `security-checklist.md`: General pre-deployment security review
- `owasp-top10-review.md`: Systematic OWASP Top 10 audit
- `compliance-checklist.md`: GDPR, HIPAA, PCI-DSS, SOC 2 requirements
- `threat-model.md`: STRIDE threat modeling template

## Integration with Your Workflow

### Pre-Commit
```bash
# Add git hooks to prevent secrets
git secrets --install
git secrets --register-aws
```

### During PR Review
```
# In PR comments
/safeguard review this PR
```

### Pre-Deployment
```bash
# Run automated scans
npm audit
docker scan myapp:latest
```

### Continuous Monitoring
- Set up GitHub Security Advisories
- Enable Dependabot alerts
- Configure SAST in CI/CD pipeline

## Philosophy

**Security is Not Optional**: Every vulnerability in production is one that could have been caught in review.

**Risk-Based Approach**: Not all issues are equal. Critical auth bypass? Stop everything. Missing security header? Important but not blocking.

**Actionable Guidance**: Don't just flag problems - provide specific fixes with code examples.

**Assume Breach**: Design systems assuming attackers will get in. How do you limit damage?

**Defense in Depth**: Multiple layers of security. If one fails, others protect.

## Severity Levels

**Critical**: Immediate action required, do not ship
- SQL injection, authentication bypass, exposed secrets, RCE

**High**: Fix before shipping to production
- XSS, CSRF, insecure direct object reference, weak crypto

**Medium**: Fix in near term (next sprint)
- Missing security headers, verbose errors, weak password policy

**Low**: Fix when convenient (backlog)
- Missing rate limiting on non-critical endpoints, outdated dependencies with no known exploits

## FAQ

**Q: Will Safeguard block my deployment?**
A: Safeguard provides recommendations, not enforcement. You decide based on risk tolerance. However, Critical findings should be addressed before shipping.

**Q: What if I'm working on an internal tool with no sensitive data?**
A: Safeguard considers context. For internal tools, severity levels may be adjusted. However, internal tools can still be attack vectors (privilege escalation, lateral movement).

**Q: How is this different from automated security scanners?**
A: Safeguard provides context-aware analysis with business logic understanding. Automated tools catch known patterns; Safeguard catches design flaws, business logic issues, and compliance gaps.

**Q: Can Safeguard review infrastructure-as-code?**
A: Yes! Safeguard reviews Terraform, CloudFormation, Kubernetes configs, Dockerfiles, and deployment scripts for security misconfigurations.

**Q: What about false positives?**
A: Safeguard aims for high signal-to-noise. If a finding doesn't apply to your context, explain why it's not exploitable. Document exceptions.

## Contributing

Found a security pattern we should check? Have a compliance framework to add? See `CONTRIBUTING.md`.

## Changelog

See `CHANGELOG.md` for version history.

## License

MIT License - See LICENSE file for details.

---

**Remember**: Security is not a one-time review. It's a continuous process. Run Safeguard regularly, especially for:
- New features touching auth, payments, or PII
- Major refactors
- Dependency updates
- Pre-production deployments
- Compliance audits
