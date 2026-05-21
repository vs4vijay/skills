# Feature Requirements Template

Use this template to structure requirements gathering conversations for new features.

## Feature Overview

**Feature Name**: [What are we building?]

**One-Liner**: [Describe in one sentence what this does]

**Requested By**: [Who needs this? Team/Customer/User segment]

**Priority**: [ ] Must-Have | [ ] Should-Have | [ ] Nice-to-Have

---

## 1. Business Context & Goals

### Why are we building this?
- What problem does it solve?
- What's the business impact?
- What happens if we don't build it?

### Success Metrics
- How will we measure success?
- What's the target metric? (e.g., "Reduce support tickets by 30%")
- How will we track this?

### Timeline & Drivers
- What's driving the timeline?
- Is this blocking something else?
- Any external deadlines? (customer commitment, compliance, competition)

---

## 2. User Experience & Use Cases

### Primary Users
- Who will use this feature?
- What's their technical skill level?
- How often will they use it?

### User Journey
Walk through the step-by-step flow:
1. User starts at...
2. They click/enter...
3. System responds with...
4. User sees...

### Key Use Cases
**Happy Path:**
- [Describe the main, expected scenario]

**Alternative Paths:**
- [Describe variations of normal usage]

**Edge Cases:**
- What happens if [unlikely but possible scenario]?
- What if the user tries to [unexpected action]?

### Error Handling
- What errors might occur?
- How should errors be communicated to users?
- Can users recover? How?

---

## 3. Technical Constraints & Integration

### System Integration
- Does this integrate with existing systems?
- Which APIs/services does it call?
- What data does it need from other systems?

### Performance Requirements
- Expected response time?
- Expected load? (requests/second, concurrent users)
- Data volume? (number of records, file sizes)

### Security & Compliance
- Is sensitive data involved?
- Any compliance requirements? (GDPR, HIPAA, SOC2, PCI)
- Who should have access?
- Any audit logging needed?

### Compatibility
- Browsers/platforms to support?
- Mobile vs desktop considerations?
- Do we need to maintain backwards compatibility?

---

## 4. Data & State Management

### Data Model
- What data needs to be stored?
- Where is the source of truth?
- How long should data be retained?

### Data Migration
- Do we need to migrate existing data?
- Any backfill scripts required?
- What happens to data created before this feature?

### Data Lifecycle
- Who owns this data?
- Can users delete/export it?
- Any data archival policies?

---

## 5. Edge Cases & Error Scenarios

### Common Edge Cases
- [ ] User is offline
- [ ] External API is down
- [ ] User provides invalid input
- [ ] Concurrent operations (race conditions)
- [ ] User session expires mid-operation
- [ ] Data is corrupted or missing
- [ ] Maximum limits exceeded (file size, volume, etc.)

### Worst Case Scenarios
- What's the worst thing that could go wrong?
- How do we prevent it?
- If it happens, how do we recover?

---

## 6. Scope & Trade-offs

### In Scope (v1)
- [List what we ARE building in the first version]

### Out of Scope (Future)
- [List what we are explicitly NOT building now]

### Trade-offs
**We're optimizing for**: [ ] Speed | [ ] Reliability | [ ] Flexibility | [ ] Cost | [ ] Other: ___

**We're deprioritizing**: [ ] Speed | [ ] Reliability | [ ] Flexibility | [ ] Cost | [ ] Other: ___

### Alternative Approaches Considered
| Approach | Pros | Cons | Decision |
|----------|------|------|----------|
| Option A | | | ✅ Chosen / ❌ Rejected |
| Option B | | | ✅ Chosen / ❌ Rejected |

### MVP Definition
**Minimum Viable Feature**: [What's the absolute minimum that delivers value?]

**Can Ship Without**:
- [Features that can wait for v2]

---

## 7. Testing & Validation

### Test Scenarios
- [ ] [Key scenario 1 to test]
- [ ] [Key scenario 2 to test]
- [ ] [Edge case to test]

### Rollout Strategy
- [ ] Feature flag? (can we turn it off if needed)
- [ ] Beta users first?
- [ ] Gradual rollout percentage?
- [ ] Full launch immediately?

### Monitoring & Observability
- What metrics should we track?
- What alerts should fire?
- How do we know if it's working correctly in production?

### Rollback Plan
- How do we roll back if something goes wrong?
- What data cleanup is needed?
- Communication plan for rollback?

---

## 8. Documentation & Communication

### User Documentation Needed
- [ ] User guide / help docs
- [ ] In-app tooltips
- [ ] Video tutorial
- [ ] FAQ / troubleshooting

### Internal Documentation
- [ ] Technical design doc
- [ ] API documentation
- [ ] Runbook / operational guide
- [ ] Decision log (why we chose this approach)

### Team Communication
- Who needs to be informed?
- Any training needed?
- Launch announcement plan?

---

## 9. Dependencies & Blockers

### Blockers
- What must be completed before we can start?
- Any external dependencies? (other teams, vendors)

### Required Resources
- Do we need any new infrastructure?
- Third-party libraries or services?
- Design assets needed?

---

## 10. Open Questions

Track unresolved questions here:

1. **Question**: [What's unclear?]
   - **Impact**: [How does this affect implementation?]
   - **Owner**: [Who will answer?]
   - **Status**: [ ] Open | [ ] Answered

2. **Question**:
   - **Impact**:
   - **Owner**:
   - **Status**: [ ] Open | [ ] Answered

---

## Sign-off

**Requirements Approved By**:
- [ ] Product/Business stakeholder
- [ ] Engineering lead
- [ ] Design (if UX involved)
- [ ] Security (if sensitive data)

**Date**: [When were requirements finalized?]

**Next Steps**:
1. [What happens next? e.g., "Create technical design doc"]
2. [e.g., "Implement MVP"]
3. [e.g., "Test with beta users"]

---

## Notes & Clarifications

[Any additional context, decisions made during discussion, or things to remember]

---

**Template Usage Tips**:
- Not every section applies to every feature - skip what's not relevant
- Start with sections 1-2 (Business + UX), then dive into technical
- Document decisions and rationale, not just facts
- Update this as you learn more - requirements evolve
- Share with stakeholders to align everyone
