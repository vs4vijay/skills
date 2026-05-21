# Technical Design Questions Checklist

Use this checklist for deep technical considerations when designing features or making architectural decisions.

---

## System Architecture

### Integration Points
- [ ] What existing services does this interact with?
- [ ] Are these services reliable? What's their SLA?
- [ ] How do we handle failures of downstream dependencies?
- [ ] Do we need circuit breakers or retry logic?
- [ ] Any rate limits on external APIs we're calling?

### Data Flow
- [ ] How does data flow through the system?
- [ ] Where is the source of truth for each piece of data?
- [ ] Do we need data synchronization between systems?
- [ ] How do we handle data consistency?
- [ ] Any caching layers needed?

### State Management
- [ ] Is this stateful or stateless?
- [ ] Where is state stored? (DB, cache, session, client)
- [ ] How do we handle state across multiple instances?
- [ ] Any race conditions to worry about?

---

## Data Design

### Database Schema
- [ ] What tables/collections do we need?
- [ ] What indexes are required for performance?
- [ ] Any foreign key relationships?
- [ ] How will this scale as data grows?
- [ ] Do we need partitioning or sharding?

### Data Types
- [ ] What are the field types and constraints?
- [ ] Any fields that should never be null?
- [ ] Max length/size for text fields?
- [ ] Numeric precision requirements?
- [ ] Date/time timezone handling?

### Data Migration
- [ ] Do we need a migration script?
- [ ] Can we do this migration with zero downtime?
- [ ] How long will migration take?
- [ ] Rollback strategy if migration fails?
- [ ] Do we need to backfill existing data?

### Data Lifecycle
- [ ] How long should we retain this data?
- [ ] Any archival or purging requirements?
- [ ] GDPR right to be forgotten implications?
- [ ] Soft delete or hard delete?

---

## Performance & Scale

### Load Estimates
- [ ] Expected requests per second?
- [ ] Peak vs average load?
- [ ] Data volume expectations? (today and 1 year from now)
- [ ] Geographic distribution of users?

### Performance Requirements
- [ ] Target response time? (p50, p95, p99)
- [ ] Any hard latency constraints?
- [ ] Acceptable throughput?
- [ ] Database query performance concerns?

### Optimization Strategy
- [ ] Can we cache results? For how long?
- [ ] CDN for static assets?
- [ ] Database connection pooling?
- [ ] Batch operations where possible?
- [ ] Async processing for heavy operations?

### Bottlenecks
- [ ] What's likely to be the bottleneck?
- [ ] How do we scale this horizontally?
- [ ] Any single points of failure?
- [ ] Resource limits? (memory, CPU, disk, network)

---

## Security & Privacy

### Authentication & Authorization
- [ ] Who can access this feature?
- [ ] How do we verify user identity?
- [ ] What permissions/roles are needed?
- [ ] How do we handle privilege escalation?
- [ ] Session management strategy?

### Data Protection
- [ ] Is any data sensitive? (PII, PCI, PHI)
- [ ] Encryption at rest? (which fields)
- [ ] Encryption in transit? (TLS version)
- [ ] How do we handle encryption keys?
- [ ] Any tokenization or masking needed?

### Input Validation
- [ ] What input do we accept from users?
- [ ] How do we sanitize/validate input?
- [ ] SQL injection risks?
- [ ] XSS risks?
- [ ] CSRF protection needed?
- [ ] File upload security? (virus scanning, file type validation)

### Audit & Compliance
- [ ] Do we need audit logs?
- [ ] What events should be logged?
- [ ] How long to retain logs?
- [ ] Any compliance requirements? (SOC2, HIPAA, PCI-DSS)
- [ ] Penetration testing needed?

---

## Error Handling & Resilience

### Error Scenarios
- [ ] What errors might occur?
- [ ] How do we categorize errors? (user error vs system error)
- [ ] Transient vs permanent failures?
- [ ] How do we communicate errors to users?

### Retry Logic
- [ ] Should we retry failed operations?
- [ ] Exponential backoff strategy?
- [ ] Max retry attempts?
- [ ] Idempotency considerations?

### Fallback Behavior
- [ ] What happens if a dependency is down?
- [ ] Can we degrade gracefully?
- [ ] Default/fallback values?
- [ ] Circuit breaker pattern needed?

### Data Integrity
- [ ] How do we ensure data isn't corrupted?
- [ ] Transactional boundaries?
- [ ] What if operation partially completes?
- [ ] Consistency vs availability trade-off?

---

## Monitoring & Observability

### Metrics
- [ ] What metrics should we track?
- [ ] Success rate / error rate?
- [ ] Latency (p50, p95, p99)?
- [ ] Throughput (requests/sec)?
- [ ] Resource utilization?
- [ ] Business metrics? (conversions, usage)

### Logging
- [ ] What should we log?
- [ ] Log levels for different events?
- [ ] Structured logging format?
- [ ] PII in logs? (don't log sensitive data)
- [ ] Correlation IDs for request tracing?

### Alerting
- [ ] What conditions should trigger alerts?
- [ ] Thresholds for alerts?
- [ ] Who gets alerted?
- [ ] Escalation path?
- [ ] On-call runbook?

### Debugging
- [ ] How will we debug issues in production?
- [ ] Can we enable debug mode for specific users?
- [ ] Request tracing across services?
- [ ] Tools for inspecting state?

---

## Testing Strategy

### Unit Tests
- [ ] What business logic needs unit tests?
- [ ] Edge cases to test?
- [ ] Mock external dependencies?

### Integration Tests
- [ ] What integrations need testing?
- [ ] Test environment setup?
- [ ] Test data needed?

### End-to-End Tests
- [ ] Key user flows to test?
- [ ] Automated E2E tests?
- [ ] Manual test scenarios?

### Performance Tests
- [ ] Load testing needed?
- [ ] Stress testing for peak load?
- [ ] Soak testing for memory leaks?

### Security Tests
- [ ] Penetration testing?
- [ ] Vulnerability scanning?
- [ ] Dependency security audit?

---

## Deployment & Operations

### Deployment Strategy
- [ ] Blue-green deployment?
- [ ] Canary release?
- [ ] Feature flags?
- [ ] Rolling deployment?
- [ ] Zero-downtime deployment?

### Configuration
- [ ] Environment-specific config?
- [ ] How do we manage secrets?
- [ ] Config changes require redeploy or dynamic?

### Infrastructure
- [ ] New servers/containers needed?
- [ ] Auto-scaling requirements?
- [ ] Database capacity sufficient?
- [ ] Network bandwidth considerations?

### Rollback Plan
- [ ] How quickly can we rollback?
- [ ] What triggers a rollback decision?
- [ ] Data cleanup needed after rollback?
- [ ] Rollback testing in staging?

### Documentation
- [ ] API documentation?
- [ ] Architecture diagrams?
- [ ] Runbook for operations team?
- [ ] Troubleshooting guide?

---

## Maintenance & Tech Debt

### Long-term Maintenance
- [ ] How complex is this to maintain?
- [ ] Any third-party dependencies with EOL concerns?
- [ ] Code quality / maintainability?
- [ ] Technical debt being introduced?

### Upgrades & Migrations
- [ ] Can we upgrade dependencies without breaking?
- [ ] Migration path to future architecture?
- [ ] Deprecation plan for old versions?

### Knowledge Sharing
- [ ] Who else needs to understand this?
- [ ] Documentation for onboarding?
- [ ] Code review coverage?

---

## Cost Considerations

### Infrastructure Costs
- [ ] Additional server/compute costs?
- [ ] Database costs? (storage, IOPS)
- [ ] Third-party API costs?
- [ ] Data transfer / bandwidth costs?

### Cost Optimization
- [ ] Can we reduce costs? (caching, compression)
- [ ] Reserved instances vs on-demand?
- [ ] Cost monitoring / alerts?

---

## Trade-offs & Alternatives

### Approach A vs Approach B

| Consideration | Approach A | Approach B | Winner |
|---------------|------------|------------|--------|
| **Complexity** | Simple | Complex | A |
| **Performance** | Slower | Faster | B |
| **Scalability** | Limited | Scales well | B |
| **Cost** | Low | High | A |
| **Time to Ship** | Quick | Longer | A |
| **Maintenance** | Easy | Harder | A |
| **Flexibility** | Limited | Flexible | B |

### Decision
- **Chosen Approach**: [A or B]
- **Rationale**: [Why did we choose this?]
- **Trade-offs Accepted**: [What are we giving up?]

---

## Questions to Ask Engineering Team

Before finalizing design:
- [ ] Does this align with our current architecture?
- [ ] Are we introducing new patterns or following existing ones?
- [ ] Any concerns about maintainability?
- [ ] What could go wrong?
- [ ] What are we not thinking about?

---

## Sign-off

**Technical Design Reviewed By**:
- [ ] Senior Engineer / Architect
- [ ] DevOps / SRE (if infrastructure changes)
- [ ] Security Engineer (if security implications)
- [ ] DBA (if database changes)

**Date**: [When approved]

---

## Notes

[Any additional technical context or decisions]

---

**Usage Tips**:
- Start with high-level architecture, then drill into details
- Not every question applies - skip what's not relevant
- Mark ⚠️ for items that are high-risk or unknown
- Document WHY you made each technical decision
- Review with senior engineers before building
