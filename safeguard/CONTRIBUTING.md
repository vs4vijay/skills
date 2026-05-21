# Contributing to Safeguard

Thank you for your interest in improving Safeguard! This document provides guidelines for contributing to the security and compliance auditor skill.

## How Can You Contribute?

### 1. Report Security Patterns We Should Detect

Found a security vulnerability pattern that Safeguard doesn't catch? We want to know!

**How to submit**:
- Open an issue with the title: "Security Pattern: [Brief Description]"
- Include:
  - **Vulnerability type** (e.g., "SQL Injection variant", "SSRF bypass")
  - **OWASP category** (if applicable)
  - **Code example** showing the vulnerability
  - **Why it's dangerous** (attack scenario)
  - **How to fix it** (remediation code)
  - **References** (CVE, CWE, OWASP links)

**Example**:
```markdown
## Security Pattern: NoSQL Injection via JSON Comparison

**OWASP Category**: A03 - Injection

**Vulnerable Code**:
```javascript
app.post('/login', async (req, res) => {
  const user = await User.findOne({ username: req.body.username, password: req.body.password });
  // If req.body.password = {"$ne": null}, this bypasses authentication!
});
```

**Attack Scenario**: Attacker sends `{"username": "admin", "password": {"$ne": null}}` to bypass password check.

**Remediation**:
```javascript
app.post('/login', async (req, res) => {
  const { username, password } = req.body;

  // Validate input types
  if (typeof username !== 'string' || typeof password !== 'string') {
    return res.status(400).json({ error: 'Invalid input' });
  }

  const user = await User.findOne({ username: { $eq: username }, password: { $eq: password } });
});
```

**References**: [NoSQL Injection](https://owasp.org/www-project-web-security-testing-guide/latest/4-Web_Application_Security_Testing/07-Input_Validation_Testing/05.6-Testing_for_NoSQL_Injection)
```

### 2. Add Compliance Frameworks

Know a compliance framework we should support? Help us add it!

**Frameworks we'd love to add**:
- ISO 27001
- NIST Cybersecurity Framework
- FedRAMP
- CCPA (California Consumer Privacy Act)
- PIPEDA (Canada)
- LGPD (Brazil)
- Industry-specific: FINRA, GLBA, FERPA, etc.

**How to contribute**:
1. Create a new section in `templates/compliance-checklist.md`
2. Include:
   - **Applies to**: Who needs to comply
   - **Key requirements**: Checklist format
   - **Implementation examples**: Code snippets
   - **Penalties**: What happens if you don't comply
   - **References**: Official documentation links

### 3. Improve Security Review Templates

Found our templates lacking? Make them better!

**Templates we have**:
- `templates/security-checklist.md`
- `templates/owasp-top10-review.md`
- `templates/compliance-checklist.md`
- `templates/threat-model.md`

**What we're looking for**:
- More specific test cases
- Better examples
- Additional checklists (e.g., mobile security, IoT security)
- Language-specific guidance (Python, Go, Rust, etc.)
- Framework-specific guidance (React, Vue, Django, Rails, etc.)

### 4. Add Real-World Examples

Security is learned best through examples. Contribute anonymized real-world findings!

**How to add an example**:
1. Add to `examples/security-review-examples.md`
2. Follow this structure:
   - **Context**: What was the feature?
   - **Vulnerable Code**: Show the bug
   - **Security Review**: Structured finding (severity, OWASP category, risk, evidence, PoC, remediation)
   - **Testing**: How to verify the fix

**IMPORTANT**:
- Anonymize all code (no real company names, IPs, domains)
- Remove any sensitive information
- Focus on educational value

### 5. Improve Documentation

Better docs = better security. Help us make Safeguard easier to use!

**Areas that need love**:
- More activation examples in README.md
- Language-specific quick start guides
- Integration guides (GitHub Actions, GitLab CI, etc.)
- Video walkthroughs (if you're into that)
- Translations (non-English docs)

## Contribution Guidelines

### Code of Conduct

- **Be respectful**: Security can be contentious. Stay professional.
- **Be helpful**: We're all learning. Share knowledge generously.
- **Be responsible**: Don't share exploits or vulnerabilities publicly without coordinated disclosure.

### Quality Standards

**For security patterns**:
- ✅ Include working code examples
- ✅ Explain the attack vector clearly
- ✅ Provide tested remediation
- ✅ Link to authoritative references
- ❌ Don't submit theoretical vulnerabilities without proof
- ❌ Don't submit false positives without explanation

**For compliance frameworks**:
- ✅ Cite official sources
- ✅ Include practical implementation guidance
- ✅ Provide code examples where applicable
- ❌ Don't provide legal advice (we're engineers, not lawyers)
- ❌ Don't oversimplify complex regulations

**For examples**:
- ✅ Use real-world scenarios
- ✅ Anonymize all sensitive data
- ✅ Include proof-of-concept (when safe)
- ❌ Don't expose actual vulnerabilities in production systems
- ❌ Don't name companies or individuals

### Testing Your Contributions

Before submitting:
1. **Verify code examples work** (copy/paste and test them)
2. **Check links** (make sure references are accessible)
3. **Run spell check** (typos undermine credibility)
4. **Follow existing formatting** (consistency matters)

### Submission Process

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b add-security-pattern-csrf`
3. **Make your changes**
4. **Commit with clear message**: `git commit -m "Add CSRF double-submit cookie pattern"`
5. **Push to your fork**: `git push origin add-security-pattern-csrf`
6. **Open a Pull Request**

**PR Description Template**:
```markdown
## Description
Brief description of what you're adding/fixing

## Type of Change
- [ ] New security pattern
- [ ] Compliance framework addition
- [ ] Template improvement
- [ ] Example addition
- [ ] Documentation update
- [ ] Bug fix

## Checklist
- [ ] Code examples tested
- [ ] Links verified
- [ ] Spell-checked
- [ ] Follows existing format
- [ ] Anonymized (if applicable)

## References
Links to OWASP, CWE, CVE, official docs, etc.
```

## What We're NOT Looking For

To keep Safeguard focused and high-quality, we won't accept:

- ❌ **Overly theoretical vulnerabilities** (must have real-world impact)
- ❌ **Tool-specific integrations** (keep Safeguard tool-agnostic)
- ❌ **Legal advice** (compliance guidance should be technical, not legal)
- ❌ **Marketing content** (no promoting specific products/services)
- ❌ **Unverified claims** (everything must be backed by authoritative sources)
- ❌ **Duplicate content** (check existing docs first)

## Security Disclosure

Found a security issue in Safeguard itself (e.g., a pattern we miss that we shouldn't)?

**Please follow responsible disclosure**:
1. **Do NOT** open a public issue
2. **Do** email security@anthropic.com with details
3. **Wait** for acknowledgment before public disclosure
4. **Coordinate** disclosure timeline with maintainers

We commit to:
- Acknowledge within 48 hours
- Provide status updates weekly
- Credit you in the fix (if desired)
- Coordinate public disclosure

## Recognition

Contributors will be recognized in:
- CHANGELOG.md (for significant contributions)
- README.md (for major features)
- Individual file headers (for specific additions)

## Questions?

- **General questions**: Open a GitHub Discussion
- **Bug reports**: Open a GitHub Issue
- **Security concerns**: Email security@anthropic.com
- **Feature requests**: Open a GitHub Issue with "Feature Request" label

## Philosophy

Safeguard exists to help developers ship secure code. Our North Star:

1. **Practical over theoretical**: Focus on vulnerabilities that matter
2. **Actionable over academic**: Provide fixes, not just findings
3. **Clear over comprehensive**: Better to cover 80% well than 100% poorly
4. **Helpful over judgmental**: We're partners, not gatekeepers

Every contribution should serve that mission.

---

Thank you for helping make the web more secure! 🔒
