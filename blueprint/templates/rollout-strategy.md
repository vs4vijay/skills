# [Feature Name] - Rollout Strategy

**Feature**: [Feature Name]
**Owner**: [Your Name]
**Date**: [YYYY-MM-DD]
**Target Launch**: [YYYY-MM-DD]

---

## Overview

**What We're Launching**: [Brief description of the feature]

**Why Gradual Rollout**: [Why not ship to 100% immediately?]
- [Reason 1: e.g., "Reduce blast radius if issues arise"]
- [Reason 2: e.g., "Test performance at scale gradually"]
- [Reason 3: e.g., "Gather feedback before full launch"]

**Success Criteria for 100% Launch**:
- [Criterion 1: e.g., "Error rate < 1% for 7 days"]
- [Criterion 2: e.g., "Latency p95 < 300ms"]
- [Criterion 3: e.g., "Positive user feedback (>80%)"]

---

## Rollout Phases

### Phase 0: Pre-Launch Preparation

**Timeline**: [1 week before Phase 1]

**Checklist**:
- [ ] Code complete and reviewed
- [ ] All tests passing (unit, integration, E2E)
- [ ] Security audit completed
- [ ] Load testing passed
- [ ] Documentation complete (user + internal)
- [ ] Monitoring/alerting configured
- [ ] Feature flag implemented and tested
- [ ] Rollback plan documented and tested
- [ ] Team trained on new feature
- [ ] Support team briefed on common issues
- [ ] Announcement drafted (internal + external)
- [ ] Status page ready for incidents

**Deliverables**:
- [ ] Deployment runbook
- [ ] Rollback runbook
- [ ] Monitoring dashboard
- [ ] Support documentation

---

### Phase 1: Internal Testing

**Timeline**: [Week 1]

**Target Audience**: Internal team only (10-20 users)

**Feature Flag**:
```python
if user.email.endswith('@company.com'):
    enable_feature = True
```

**Objectives**:
- Validate end-to-end functionality
- Test error handling
- Verify monitoring/alerting
- Identify usability issues

**Success Criteria**:
- [ ] All critical flows work
- [ ] Zero P0/P1 bugs
- [ ] Team provides positive feedback
- [ ] Monitoring dashboards show healthy metrics

**Monitoring Focus**:
- Error rate
- Latency (p50, p95, p99)
- Feature adoption (% of internal users using it)
- Bug reports

**Go/No-Go Decision**: [Date]
- **Go**: Proceed to Phase 2 if all success criteria met
- **No-Go**: Fix issues, re-test Phase 1

---

### Phase 2: Beta Users

**Timeline**: [Week 2-3]

**Target Audience**: 5% of users
- Selection method: [Random, specific segments, opt-in beta program?]
- Size: ~[X] users

**Feature Flag**:
```python
if user.id in beta_user_ids or random() < 0.05:
    enable_feature = True
```

**Objectives**:
- Test at moderate scale
- Gather real user feedback
- Identify edge cases
- Validate performance under load

**Success Criteria**:
- [ ] Error rate < 1%
- [ ] Latency p95 < 300ms
- [ ] User satisfaction > 80% (via survey)
- [ ] No P0/P1 bugs for 3 days

**Monitoring Focus**:
- Error rate (by error type)
- Latency (by endpoint)
- User feedback (surveys, support tickets)
- Feature adoption
- Performance metrics (CPU, memory, database queries)

**Feedback Collection**:
- In-app survey after 3 days
- Support ticket tagging
- User interviews (5-10 users)

**Alert Thresholds**:
- Error rate > 2%: Alert on-call, pause rollout
- Latency p95 > 500ms: Alert on-call, investigate
- P0 bug: Immediate rollback

**Go/No-Go Decision**: [Date]
- **Go**: Proceed to Phase 3 if all success criteria met
- **No-Go**: Fix issues, extend Phase 2, or rollback

---

### Phase 3: Gradual Rollout

**Timeline**: [Week 4-6]

**Rollout Schedule**:

| Date | Percentage | Users | Hold Period | Go/No-Go Criteria |
|------|------------|-------|-------------|-------------------|
| Week 4 Mon | 10% | ~X users | 2 days | Error < 1%, Latency OK |
| Week 4 Wed | 25% | ~X users | 2 days | Error < 1%, Latency OK |
| Week 5 Mon | 50% | ~X users | 3 days | Error < 1%, Latency OK |
| Week 5 Thu | 75% | ~X users | 3 days | Error < 1%, Latency OK |
| Week 6 Mon | 100% | All users | - | Full launch! |

**Feature Flag**:
```python
rollout_percentage = get_feature_flag('new_feature_rollout_percentage')
if hash(user.id) % 100 < rollout_percentage:
    enable_feature = True
```

**Automatic Rollback Triggers**:
- Error rate > 2% for 5 minutes
- Latency p95 > 1s for 5 minutes
- > 5 critical alerts in 10 minutes
- Database CPU > 90% for 10 minutes

**Manual Rollback Triggers**:
- P0 bug discovered
- Data corruption detected
- Security vulnerability found
- Negative user sentiment spike

**Hold Period**:
- Wait at each percentage for [X days]
- Monitor metrics closely
- Collect user feedback
- Fix any issues before proceeding

**Success Criteria at Each Step**:
- Error rate < 1%
- Latency p95 < 300ms
- No P0/P1 bugs
- Support ticket volume normal
- User feedback positive

**Go/No-Go Decision at Each Step**: [Decision maker]
- **Go**: Proceed to next percentage
- **Hold**: Extend hold period, investigate issues
- **Rollback**: Reduce percentage or disable feature

---

### Phase 4: Full Launch (100%)

**Timeline**: [Week 6+]

**Announcement**:
- Internal: Slack announcement
- External: Blog post, email, social media
- Timing: [Date and time]

**Monitoring Intensity**:
- First 24 hours: On-call engineer monitoring
- First week: Daily metrics review
- First month: Weekly metrics review

**Success Criteria for Stable Launch**:
- [ ] Error rate < 0.5% for 7 days
- [ ] Latency within SLOs for 7 days
- [ ] No P0/P1 bugs for 14 days
- [ ] User feedback positive
- [ ] Support ticket volume normal

**Post-Launch Actions**:
- [ ] Remove feature flag (after 2 weeks of stability)
- [ ] Archive old code paths
- [ ] Update documentation
- [ ] Retrospective meeting
- [ ] Publish launch metrics

---

### Phase 5: Cleanup

**Timeline**: [2-4 weeks after 100% launch]

**Checklist**:
- [ ] Remove feature flag code
- [ ] Delete old code paths
- [ ] Archive unused database tables/columns
- [ ] Update API documentation
- [ ] Update user documentation
- [ ] Remove temporary monitoring dashboards
- [ ] Post-mortem/retrospective
- [ ] Update runbooks
- [ ] Archive rollout logs/metrics

---

## Feature Flag Configuration

### Feature Flag Details

**Flag Name**: `enable_[feature_name]`

**Flag Type**: Percentage rollout

**Targeting**:
- By user ID (for beta users)
- By percentage (for gradual rollout)
- By user properties (e.g., premium users only)
- By environment (staging, production)

**Implementation Example**:
```python
from feature_flags import FeatureFlag

def is_feature_enabled(user_id):
    return FeatureFlag.is_enabled(
        'enable_new_feature',
        user_id=user_id,
        default=False
    )

# In application code
if is_feature_enabled(user.id):
    # New feature code
    return new_implementation()
else:
    # Old feature code
    return old_implementation()
```

### Feature Flag Management

**Tool**: [LaunchDarkly, Unleash, Split.io, custom service]

**Who Can Change Flags**:
- Engineering lead
- On-call engineer
- Deployment automation (for automatic rollback)

**Change Process**:
- Test changes in staging first
- Notify team in Slack before production change
- Log all flag changes

---

## Rollback Plan

### Rollback Levels

#### Level 1: Feature Flag Rollback (Instant)
**Action**: Set feature flag to 0% or disable

**Impact**: All users immediately use old code path

**Execution Time**: < 1 minute

**When to Use**: Any issues detected (bugs, performance, errors)

**Steps**:
```bash
# Via feature flag UI
Set 'enable_new_feature' to 0%

# Or via CLI
feature-flag set enable_new_feature --percentage=0
```

#### Level 2: Code Rollback (5 minutes)
**Action**: Deploy previous application version

**Impact**: Entire application reverts to previous version

**Execution Time**: 5-10 minutes

**When to Use**: Feature flag doesn't work, systemic issue

**Steps**:
```bash
# Kubernetes rollback
kubectl rollout undo deployment/app-name

# Or redeploy previous version
kubectl apply -f deployments/app-v1.2.3.yaml
```

#### Level 3: Database Rollback (15-30 minutes)
**Action**: Restore database or run rollback migration

**Impact**: Data reverted to previous state

**Execution Time**: 15-30 minutes

**When to Use**: Data corruption, migration failure

**Steps**:
```bash
# Run rollback migration
alembic downgrade -1

# Or restore from backup (if needed)
psql -h db.example.com -U admin -d production < backup_2026_05_21.sql
```

### Rollback Decision Tree

```
Issue Detected
    │
    ├─> Minor issue (error rate 1-2%)
    │   └─> Pause rollout, investigate
    │
    ├─> Moderate issue (error rate 2-5%)
    │   └─> Rollback to previous percentage (Level 1)
    │
    ├─> Severe issue (error rate > 5%, P0 bug)
    │   └─> Complete rollback to 0% (Level 1)
    │
    └─> Critical issue (data corruption, security)
        └─> Full rollback (Level 2 or 3)
```

### Rollback Communication

**Internal**:
- Slack: #engineering, #incidents
- Email: engineering@company.com
- Incident ticket: Document issue and resolution

**External** (if public-facing feature):
- Status page: Update with incident
- Email: Notify affected users (if needed)
- Social media: Post update (if needed)

---

## Monitoring & Alerting

### Key Metrics to Monitor

**Business Metrics**:
- Feature adoption rate (% of users using new feature)
- User engagement (actions per user)
- Conversion rate (if applicable)
- User satisfaction (surveys, NPS)

**Technical Metrics**:
- Error rate (overall and by error type)
- Latency (p50, p95, p99)
- Throughput (requests per second)
- Success rate

**Infrastructure Metrics**:
- CPU utilization
- Memory usage
- Database performance (query latency, connection pool)
- Cache hit rate
- Queue depth (if applicable)

### Dashboards

**Executive Dashboard**: High-level business metrics

**Operations Dashboard**: Real-time technical metrics

**Rollout Dashboard**:
- Current rollout percentage
- Error rate by cohort
- Latency by cohort
- User feedback sentiment

### Alerts

**Critical** (Page on-call immediately):
- Error rate > 5% for 5 minutes
- Latency p95 > 1s for 5 minutes
- Database down or unreachable
- Data corruption detected

**Warning** (Slack notification):
- Error rate > 2% for 10 minutes
- Latency p95 > 500ms for 10 minutes
- Rollout paused
- Negative user feedback spike

**Info** (Dashboard only):
- Rollout percentage increased
- Feature flag changed
- Deployment completed

### On-Call Coverage

**Phase 1-2**: [Engineer name], backup [Engineer name]

**Phase 3-4**: [Rotating on-call], backup [Engineering lead]

**Escalation**: [Engineering manager] → [CTO]

---

## Testing Before Rollout

### Pre-Rollout Testing Checklist

**Unit Tests**:
- [ ] All tests passing
- [ ] Code coverage > 80%
- [ ] New code covered by tests

**Integration Tests**:
- [ ] API integration tests passing
- [ ] Database integration tests passing
- [ ] External service integration tests passing

**End-to-End Tests**:
- [ ] Critical user flows tested
- [ ] Cross-browser testing (if web)
- [ ] Mobile testing (if applicable)

**Performance Tests**:
- [ ] Load test: Sustained 1000 req/s for 1 hour
- [ ] Stress test: Ramp to breaking point
- [ ] Spike test: Handle 10x traffic spike
- [ ] Soak test: Run 24 hours with no degradation

**Security Tests**:
- [ ] OWASP Top 10 vulnerability scan
- [ ] Penetration test (if high-risk feature)
- [ ] Dependency vulnerability scan

**Staging Validation**:
- [ ] Deployed to staging environment
- [ ] Feature flag tested in staging
- [ ] Rollback tested in staging
- [ ] Monitoring tested in staging

---

## Communication Plan

### Internal Communication

**Pre-Launch** (1 week before):
- [ ] Engineering team: Slack + email
- [ ] Product team: Demo + Q&A
- [ ] Support team: Training session
- [ ] Customer success: Feature overview

**During Rollout**:
- [ ] Daily standups: Rollout status update
- [ ] Slack #rollout channel: Real-time updates
- [ ] Dashboards: Visible to all teams

**Post-Launch**:
- [ ] Engineering all-hands: Retrospective
- [ ] Blog post: Engineering learnings
- [ ] Documentation: Updated

### External Communication

**Pre-Launch**:
- [ ] Beta users: Email invitation
- [ ] Early adopters: Opt-in announcement

**Launch Day**:
- [ ] Blog post: Feature announcement
- [ ] Email: Notify all users
- [ ] Social media: Twitter, LinkedIn
- [ ] Changelog: Update product changelog

**Post-Launch**:
- [ ] Success metrics: Share publicly (if appropriate)
- [ ] User stories: Highlight happy customers

---

## Risk Assessment

### High Risk Scenarios

**Risk 1: [Describe high-impact risk]**

**Probability**: [ ] Low | [x] Medium | [ ] High

**Impact**: [ ] Low | [ ] Medium | [x] High

**Mitigation**:
- [Action 1 to reduce risk]
- [Action 2 to reduce risk]

**Contingency Plan**:
- [What to do if risk materializes]

### Medium Risk Scenarios

**Risk 2: [...]**

### Low Risk Scenarios

**Risk 3: [...]**

---

## Success Metrics

### Definition of Success

**Short-term** (First 30 days):
- [ ] Error rate < 0.5%
- [ ] Latency within SLOs
- [ ] Feature adoption: [X%] of users
- [ ] User satisfaction: [Y]% positive
- [ ] Zero P0/P1 bugs

**Long-term** (First 90 days):
- [ ] Feature adoption: [X%] of users
- [ ] Business metric improvement: [Specific goal]
- [ ] Support ticket reduction: [X%]
- [ ] User retention increase: [Y%]

### Metrics Tracking

**How We'll Measure**:
- Analytics events: Track feature usage
- User surveys: Collect feedback
- Support tickets: Monitor volume/sentiment
- Business KPIs: Revenue, retention, engagement

**Dashboard**: [Link to metrics dashboard]

**Review Cadence**:
- Daily: First week
- Weekly: First month
- Monthly: Ongoing

---

## Retrospective

[To be completed after full launch]

### What Went Well
- [...]

### What Didn't Go Well
- [...]

### What We Learned
- [...]

### Action Items for Next Rollout
- [...]

---

## Appendix

### Rollout Timeline (Gantt Chart)

```
Phase 0: Pre-Launch  [====]
Phase 1: Internal    [==]
Phase 2: Beta        [====]
Phase 3: Gradual     [========]
Phase 4: Full Launch [==]
Phase 5: Cleanup     [====]
                     ├────────────────────────┤
                     Week 1      Week 4      Week 8
```

### Key Dates

| Milestone | Date | Owner | Status |
|-----------|------|-------|--------|
| Code complete | 2026-05-21 | [Name] | ✅ Done |
| Security audit | 2026-05-25 | [Name] | 🔄 In Progress |
| Phase 1 start | 2026-06-01 | [Name] | ⏸️ Pending |
| Phase 2 start | 2026-06-08 | [Name] | ⏸️ Pending |
| Phase 3 start | 2026-06-15 | [Name] | ⏸️ Pending |
| 100% launch | 2026-06-29 | [Name] | ⏸️ Pending |
| Cleanup | 2026-07-15 | [Name] | ⏸️ Pending |

### Contact Information

**Rollout Owner**: [Name, email]
**Engineering Lead**: [Name, email]
**Product Manager**: [Name, email]
**On-Call Engineer**: [Name, PagerDuty link]

### Related Documents

- [Technical Design Doc](link)
- [Feature Requirements](link)
- [Security Audit Report](link)
- [Load Testing Results](link)
- [Rollback Runbook](link)
