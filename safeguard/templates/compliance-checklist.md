# Compliance Checklist

Comprehensive checklist for GDPR, HIPAA, PCI-DSS, and SOC 2 compliance.

---

## GDPR (General Data Protection Regulation)

**Applies to**: Any organization processing EU residents' personal data (regardless of where organization is located)

### Lawful Basis for Processing
- [ ] Lawful basis documented for each data processing activity:
  - [ ] Consent (freely given, specific, informed, unambiguous)
  - [ ] Contract (necessary for contract performance)
  - [ ] Legal obligation
  - [ ] Vital interests (life-or-death situations)
  - [ ] Public task
  - [ ] Legitimate interests (balanced against individual rights)

### Consent Management
- [ ] Consent is opt-in (not pre-checked boxes)
- [ ] Consent is granular (separate consent for different purposes)
- [ ] Clear explanation of what data is collected and why
- [ ] Easy to withdraw consent (as easy as giving it)
- [ ] Record of consent maintained (who, when, what)
- [ ] Children's consent requires parental approval (under 16 in EU, varies by country)

### Privacy Policy & Transparency
- [ ] Privacy policy accessible and written in clear language
- [ ] Privacy policy includes:
  - [ ] What data is collected
  - [ ] Why it's collected (purpose)
  - [ ] Legal basis for processing
  - [ ] How long data is retained
  - [ ] Who data is shared with (third parties)
  - [ ] Data subject rights
  - [ ] Contact information for data controller
  - [ ] Right to lodge complaint with supervisory authority
- [ ] Privacy policy updated when practices change

### Data Subject Rights
- [ ] **Right to Access**: Users can request copy of their data
  - [ ] Data export functionality implemented (JSON, CSV, or XML)
  - [ ] Respond within 1 month of request
- [ ] **Right to Rectification**: Users can correct inaccurate data
  - [ ] Profile editing functionality
- [ ] **Right to Erasure** ("Right to be Forgotten"): Users can delete their data
  - [ ] Account deletion functionality
  - [ ] Data deleted within reasonable timeframe (30 days typical)
  - [ ] Consider retention requirements (legal, accounting)
- [ ] **Right to Data Portability**: Users can receive data in machine-readable format
  - [ ] Export in structured format (JSON, CSV)
  - [ ] Include all data user provided or generated
- [ ] **Right to Object**: Users can stop processing for direct marketing, etc.
  - [ ] Unsubscribe from marketing emails
  - [ ] Stop automated decision-making
- [ ] **Right to Restrict Processing**: Users can limit how data is used
  - [ ] Pause processing while accuracy is disputed

### Data Minimization & Storage Limitation
- [ ] Collect only data necessary for stated purpose
- [ ] Data retention policy documented
- [ ] Data deleted when no longer needed
- [ ] Automated deletion processes in place
- [ ] Regular review of stored data

### Security Measures
- [ ] Personal data encrypted at rest
- [ ] Personal data encrypted in transit (HTTPS/TLS)
- [ ] Access controls (role-based access)
- [ ] Audit logs for data access
- [ ] Pseudonymization/anonymization where possible
- [ ] Regular security testing

### Data Breach Notification
- [ ] Process for detecting breaches
- [ ] Notify supervisory authority within 72 hours (if risk to individuals)
- [ ] Notify affected individuals without undue delay (if high risk)
- [ ] Document all breaches (even if not reported)

### Data Protection Officer (DPO)
- [ ] DPO appointed (required for public authorities, large-scale monitoring, or special categories of data)
- [ ] DPO contact information published
- [ ] DPO involved in data protection decisions

### Data Processing Agreements (DPA)
- [ ] DPA in place with all processors (vendors, subcontractors)
- [ ] DPA includes GDPR-required clauses
- [ ] Processors vetted for GDPR compliance

### International Transfers
- [ ] Identify all transfers outside EU/EEA
- [ ] Adequate safeguards in place:
  - [ ] Adequacy decision (e.g., EU-US Data Privacy Framework)
  - [ ] Standard Contractual Clauses (SCCs)
  - [ ] Binding Corporate Rules (BCRs)

### Cookie Compliance
- [ ] Cookie banner for non-essential cookies
- [ ] Cookies set only after consent (not before)
- [ ] Cookie policy lists all cookies and their purposes
- [ ] Easy to reject cookies (not just "Accept")

### Implementation Checklist
```javascript
// Example: Data export (Right to Access)
app.get('/api/user/export', authenticateUser, async (req, res) => {
  const userId = req.user.id;
  const userData = {
    profile: await User.findById(userId),
    orders: await Order.find({ userId }),
    preferences: await Preferences.find({ userId }),
    // Include all user data
  };
  res.json(userData);
});

// Example: Account deletion (Right to Erasure)
app.delete('/api/user/account', authenticateUser, async (req, res) => {
  const userId = req.user.id;
  await User.findByIdAndDelete(userId);
  await Order.updateMany({ userId }, { $set: { userId: null, anonymized: true } });
  // Keep anonymized purchase history for accounting/legal
  res.json({ message: 'Account deleted' });
});
```

### GDPR Penalties
- Up to €20 million or 4% of annual global turnover (whichever is higher)

---

## HIPAA (Health Insurance Portability and Accountability Act)

**Applies to**: Covered entities (healthcare providers, health plans, healthcare clearinghouses) and business associates in the US

### What is PHI (Protected Health Information)?
Any health information that can identify an individual:
- Name, address, dates (birth, admission, discharge, death)
- Phone, fax, email
- SSN, medical record number, health plan number
- Account numbers, certificate/license numbers
- Vehicle identifiers, device identifiers
- URLs, IP addresses (if linked to individual)
- Biometric identifiers (fingerprints, voiceprints)
- Full-face photos
- Any other unique identifying number/characteristic
- PLUS: Past, present, or future physical/mental health, healthcare provision, or payment

### Administrative Safeguards
- [ ] Security officer designated
- [ ] Workforce security (authorization, supervision, clearance, termination procedures)
- [ ] Information access management (least privilege)
- [ ] Security awareness training (for all employees)
- [ ] Incident response procedures
- [ ] Contingency plan (backup, disaster recovery, emergency mode operations)
- [ ] Business Associate Agreements with all vendors/subcontractors
- [ ] Periodic security evaluation

### Physical Safeguards
- [ ] Facility access controls (badge access, visitor logs)
- [ ] Workstation security (screen locks, clean desk policy)
- [ ] Device and media controls (disposal, reuse, accountability)

### Technical Safeguards
- [ ] **Access Controls**:
  - [ ] Unique user IDs for each person
  - [ ] Emergency access procedures
  - [ ] Automatic logoff after inactivity (15 minutes recommended)
  - [ ] Encryption and decryption
- [ ] **Audit Controls**: Track and log all access to PHI
- [ ] **Integrity Controls**: Protect PHI from alteration or destruction
- [ ] **Transmission Security**: Encrypt PHI in transit (TLS 1.2+)

### Encryption Requirements
- [ ] PHI encrypted at rest (AES-256)
- [ ] PHI encrypted in transit (TLS 1.2+)
- [ ] Encryption keys managed securely
- [ ] Encrypted backups
- [ ] Full disk encryption on devices with PHI

### Audit Logging
- [ ] Log all PHI access (who, what, when, where)
- [ ] Logs retained for 6 years (same as HIPAA documentation)
- [ ] Logs protected from tampering
- [ ] Regular log review for suspicious activity

### Breach Notification
- [ ] Breach discovered and contained
- [ ] Risk assessment performed (is notification required?)
- [ ] Notify affected individuals within 60 days
- [ ] Notify HHS (within 60 days if <500 affected, immediately if 500+)
- [ ] Notify media if 500+ in same state/jurisdiction
- [ ] Document breach (even if not reported)

### Business Associate Agreements (BAA)
- [ ] BAA in place with all business associates
- [ ] BAA includes required HIPAA provisions
- [ ] Subcontractor BAAs flow down

### Minimum Necessary Rule
- [ ] Access limited to minimum necessary for job function
- [ ] Role-based access control (RBAC)
- [ ] Routine disclosures limited to minimum necessary

### De-identification
For research/analytics, consider de-identifying PHI:
- **Safe Harbor Method**: Remove 18 identifiers (name, address, dates, SSN, etc.)
- **Expert Determination**: Statistician certifies very low risk of re-identification

### Implementation Checklist
```python
# Example: Audit logging for PHI access
@app.route('/api/patient/<patient_id>')
@require_auth
def get_patient(patient_id):
    # Log access
    audit_log.info({
        'action': 'PHI_ACCESS',
        'user_id': current_user.id,
        'user_name': current_user.name,
        'patient_id': patient_id,
        'timestamp': datetime.now(),
        'ip_address': request.remote_addr
    })

    patient = Patient.query.get(patient_id)
    return jsonify(patient)

# Example: Session timeout
app.config['PERMANENT_SESSION_LIFETIME'] = timedelta(minutes=15)

# Example: Minimum necessary - return only needed fields
def get_patient_summary(patient_id):
    patient = Patient.query.get(patient_id)
    return {
        'id': patient.id,
        'name': patient.name,
        'dob': patient.dob
        # Don't return full medical history if not needed
    }
```

### HIPAA Penalties
- Tier 1 (Unknowing): $100-$50,000 per violation
- Tier 2 (Reasonable cause): $1,000-$50,000 per violation
- Tier 3 (Willful neglect, corrected): $10,000-$50,000 per violation
- Tier 4 (Willful neglect, not corrected): $50,000 per violation
- Annual maximum: $1.5 million per violation category

---

## PCI-DSS (Payment Card Industry Data Security Standard)

**Applies to**: Any entity that stores, processes, or transmits cardholder data

### What is Cardholder Data?
- **PAN (Primary Account Number)**: The credit card number
- **Cardholder Name**
- **Expiration Date**
- **Service Code**

### What is Sensitive Authentication Data (SAD)?
**NEVER store these**, even encrypted:
- **CVV/CVC/CVV2/CVC2** (3-4 digit security code)
- **Full magnetic stripe data** (track data)
- **PIN** or **PIN block**

### Best Practice: Use a Payment Processor
**Recommendation**: Use Stripe, PayPal, Braintree, Square, etc. instead of handling raw card data yourself.
- Reduces PCI scope dramatically
- They handle PCI compliance
- You only need PCI-DSS SAQ A (simplest questionnaire)

### If You Must Handle Card Data

#### Build and Maintain a Secure Network (Requirements 1-2)
- [ ] **Req 1**: Firewalls protecting cardholder data
  - [ ] Network segmentation (isolate cardholder data environment)
  - [ ] Firewall rules documented and reviewed
  - [ ] Inbound traffic restricted
- [ ] **Req 2**: Don't use vendor defaults
  - [ ] Change default passwords
  - [ ] Remove unnecessary accounts
  - [ ] Disable unnecessary services

#### Protect Cardholder Data (Requirements 3-4)
- [ ] **Req 3**: Protect stored cardholder data
  - [ ] Minimize data storage (store only what's needed)
  - [ ] **Don't store CVV, full track data, or PIN**
  - [ ] Truncate PAN when displayed (show first 6 and last 4 only)
  - [ ] Encrypt stored PAN (AES-256)
  - [ ] Key management (secure generation, storage, rotation)
- [ ] **Req 4**: Encrypt transmission of cardholder data
  - [ ] TLS 1.2+ for transmission over public networks
  - [ ] Never send PAN via email, chat, SMS
  - [ ] Use strong cryptography and security protocols

#### Maintain a Vulnerability Management Program (Requirements 5-6)
- [ ] **Req 5**: Use and update anti-virus
  - [ ] Anti-virus on all systems (especially those accessing cardholder data)
  - [ ] Regular updates
- [ ] **Req 6**: Develop secure systems
  - [ ] Patch critical vulnerabilities within 30 days
  - [ ] Secure coding practices (OWASP Top 10)
  - [ ] Code review or static analysis for custom code
  - [ ] Change control processes

#### Implement Strong Access Control (Requirements 7-8)
- [ ] **Req 7**: Restrict access by business need-to-know
  - [ ] Role-based access control (RBAC)
  - [ ] Least privilege
  - [ ] Default deny-all
- [ ] **Req 8**: Identify and authenticate access
  - [ ] Unique user IDs (no shared accounts)
  - [ ] Strong passwords (7+ characters, complexity)
  - [ ] Multi-factor authentication for remote access
  - [ ] Lock out after 6 failed login attempts
  - [ ] Session timeout after 15 minutes of inactivity

#### Regularly Monitor and Test Networks (Requirements 9-10)
- [ ] **Req 9**: Restrict physical access
  - [ ] Physical access controls to cardholder data
  - [ ] Visitor logs
  - [ ] Secure disposal of media with cardholder data (shred, incinerate)
- [ ] **Req 10**: Track and monitor access
  - [ ] Audit trails for all access to cardholder data
  - [ ] Log user IDs, timestamps, access type, resources
  - [ ] Logs retained for at least 1 year (3 months immediately available)
  - [ ] Daily log review

#### Maintain an Information Security Policy (Requirements 11-12)
- [ ] **Req 11**: Test security systems regularly
  - [ ] Quarterly vulnerability scans (by ASV)
  - [ ] Annual penetration testing
  - [ ] File integrity monitoring
  - [ ] Intrusion detection/prevention
- [ ] **Req 12**: Information security policy
  - [ ] Security policy documented and distributed
  - [ ] Risk assessment performed annually
  - [ ] Security awareness training
  - [ ] Incident response plan

### Tokenization
- [ ] Replace PAN with token for storage
- [ ] Token has no exploitable value
- [ ] Mapping stored securely (ideally by payment processor)

### Implementation Checklist
```javascript
// DON'T: Handle raw card data
app.post('/api/payment', (req, res) => {
  const { cardNumber, cvv, expiry } = req.body; // NO!
  processPayment(cardNumber, cvv, expiry);
});

// DO: Use Stripe (or similar)
const stripe = require('stripe')(process.env.STRIPE_SECRET_KEY);

app.post('/api/payment', async (req, res) => {
  const { paymentMethodId, amount } = req.body;

  const paymentIntent = await stripe.paymentIntents.create({
    amount: amount,
    currency: 'usd',
    payment_method: paymentMethodId,
    confirm: true
  });

  res.json({ success: true });
  // Stripe handles card data, you never see it!
});

// If displaying stored cards, truncate PAN
function displayCard(pan) {
  return `${pan.substring(0, 6)}******${pan.substring(pan.length - 4)}`;
  // e.g., "411111******1111"
}

// NEVER log card data
logger.info(`Payment processed for order ${orderId}`);
// NOT: logger.info(`Card ${cardNumber} charged ${amount}`);
```

### PCI Compliance Levels
- **Level 1**: 6M+ transactions/year → Annual on-site audit by QSA (Qualified Security Assessor)
- **Level 2**: 1-6M transactions/year → Annual SAQ (Self-Assessment Questionnaire)
- **Level 3**: 20K-1M e-commerce transactions/year → Annual SAQ
- **Level 4**: <20K transactions/year → Annual SAQ

### PCI Penalties
- Fines from payment brands (Visa, Mastercard): $5,000-$100,000/month
- Increased transaction fees
- Loss of ability to process cards (worst case)

---

## SOC 2 (Service Organization Control 2)

**Applies to**: SaaS providers, cloud service providers, data centers

### Trust Service Criteria (TSC)

#### Security (Required for all SOC 2)
- [ ] **CC1**: Control Environment
  - [ ] Security governance structure
  - [ ] Security policies and procedures
  - [ ] Management commitment to security
- [ ] **CC2**: Communication and Information
  - [ ] Security information communicated internally
  - [ ] Security requirements communicated to vendors
- [ ] **CC3**: Risk Assessment
  - [ ] Risk assessment performed regularly
  - [ ] Risks identified and mitigated
- [ ] **CC4**: Monitoring
  - [ ] Security controls monitored
  - [ ] Deviations detected and corrected
- [ ] **CC5**: Control Activities
  - [ ] Logical access controls (authentication, authorization)
  - [ ] System operations (change management, incident response)
  - [ ] Change management (code review, testing, approvals)
- [ ] **CC6**: Logical and Physical Access
  - [ ] User access provisioning and de-provisioning
  - [ ] Authentication (MFA for privileged access)
  - [ ] Authorization (RBAC, least privilege)
  - [ ] Physical access controls
- [ ] **CC7**: System Operations
  - [ ] Capacity monitoring
  - [ ] System backups
  - [ ] Incident response
- [ ] **CC8**: Change Management
  - [ ] Change approval process
  - [ ] Testing before production
  - [ ] Rollback procedures
- [ ] **CC9**: Risk Mitigation
  - [ ] Vulnerability scanning
  - [ ] Penetration testing
  - [ ] Security patching

#### Availability (Optional)
- [ ] System uptime monitoring
- [ ] SLA defined and monitored
- [ ] Redundancy and failover
- [ ] Disaster recovery plan
- [ ] Regular DR testing

#### Processing Integrity (Optional)
- [ ] Data processing is complete, valid, accurate, timely, authorized
- [ ] Input validation
- [ ] Error handling and correction
- [ ] Batch processing controls

#### Confidentiality (Optional)
- [ ] Confidential information identified
- [ ] Confidential information protected (encryption, access controls)
- [ ] NDAs with employees and vendors
- [ ] Secure disposal of confidential information

#### Privacy (Optional)
- [ ] Notice: Privacy policy describes data practices
- [ ] Choice and Consent: Users can opt-in/out
- [ ] Collection: Only collect what's necessary
- [ ] Use, Retention, Disposal: Use data only for stated purposes, retain appropriately, dispose securely
- [ ] Access: Users can access and correct their data
- [ ] Disclosure to Third Parties: Contracts in place, vetted for privacy
- [ ] Security: Protect personal information
- [ ] Quality: Data is accurate and complete
- [ ] Monitoring and Enforcement: Monitor compliance, enforce policies

### SOC 2 Type I vs Type II
- **Type I**: Controls are designed appropriately (point in time)
- **Type II**: Controls operate effectively over time (6-12 months)

### Common Control Requirements

#### Access Control
- [ ] Unique user IDs
- [ ] Strong passwords (12+ characters, complexity)
- [ ] MFA for privileged access
- [ ] Role-based access (RBAC)
- [ ] Least privilege
- [ ] Access reviews (quarterly)
- [ ] Timely de-provisioning (same day for terminations)

#### Change Management
- [ ] Change request and approval process
- [ ] Code review (peer review or automated)
- [ ] Testing in non-production environment
- [ ] Deployment approvals
- [ ] Rollback plan
- [ ] Change log/audit trail

#### Vendor Management
- [ ] Vendor risk assessment
- [ ] Due diligence (security questionnaires, SOC 2 reports)
- [ ] Contracts with security requirements
- [ ] Annual vendor reviews

#### Incident Response
- [ ] Incident response plan documented
- [ ] Incident detection (monitoring, alerting)
- [ ] Incident classification (severity levels)
- [ ] Incident response procedures
- [ ] Post-incident review

#### Business Continuity & Disaster Recovery
- [ ] Business impact analysis
- [ ] Backup procedures (automated, tested)
- [ ] Disaster recovery plan
- [ ] Annual DR testing
- [ ] Documented recovery time objectives (RTO) and recovery point objectives (RPO)

#### Logging and Monitoring
- [ ] Security event logging (authentication, authorization, changes)
- [ ] Log aggregation and retention
- [ ] Log review (automated alerts + periodic manual review)
- [ ] SIEM (Security Information and Event Management) or similar

#### Encryption
- [ ] Data encrypted at rest (AES-256)
- [ ] Data encrypted in transit (TLS 1.2+)
- [ ] Key management (generation, storage, rotation)

#### Security Testing
- [ ] Vulnerability scanning (quarterly or more)
- [ ] Penetration testing (annually)
- [ ] Remediation tracking

### Implementation Checklist
```javascript
// Access control: RBAC
const roles = {
  admin: ['read', 'write', 'delete'],
  user: ['read', 'write'],
  viewer: ['read']
};

function authorize(user, action) {
  return roles[user.role]?.includes(action);
}

// Change management: Require approvals for production deploys
// (Use GitHub branch protection, CI/CD approvals)

// Logging: Security events
logger.info('User login', {
  userId: user.id,
  ip: req.ip,
  timestamp: new Date(),
  success: true
});

// Incident response: Alert on suspicious activity
if (failedLoginAttempts > 5) {
  alertSecurityTeam('Possible brute force attack', { userId, ip });
}
```

### SOC 2 Audit Process
1. **Readiness Assessment** (optional): Pre-audit gap analysis
2. **Scoping**: Define systems, TSC, time period
3. **Audit**: Auditor reviews controls, tests evidence
4. **Report**: SOC 2 Type I or Type II report issued
5. **Continuous Compliance**: Maintain controls, prepare for next audit

---

## Compliance Summary Checklist

### Quick Reference
- [ ] **GDPR**: Privacy policy, consent, data export, account deletion, audit logs
- [ ] **HIPAA**: PHI encrypted, audit logs, BAAs, session timeouts, breach notification
- [ ] **PCI-DSS**: Use payment processor (Stripe), never store CVV, tokenization, network segmentation
- [ ] **SOC 2**: Access controls, change management, logging, vendor management, incident response

### Documentation Required
- [ ] Privacy policy (GDPR, SOC 2 Privacy)
- [ ] Data retention policy (GDPR, HIPAA)
- [ ] Incident response plan (HIPAA, SOC 2)
- [ ] Business continuity/disaster recovery plan (HIPAA, SOC 2)
- [ ] Security policies (all)
- [ ] Vendor contracts/BAAs (HIPAA, SOC 2)
- [ ] Risk assessments (GDPR, SOC 2)
- [ ] Training records (HIPAA, SOC 2)

### Regular Activities
- [ ] **Quarterly**: Vulnerability scans, access reviews, log reviews
- [ ] **Annually**: Penetration testing, DR testing, security training, policy reviews, risk assessments
- [ ] **Ongoing**: Security monitoring, incident response, change management, audit logging

---

**Note**: This checklist provides an overview. Consult with legal counsel and compliance experts for your specific situation. Compliance requirements evolve - stay updated on latest regulations.
