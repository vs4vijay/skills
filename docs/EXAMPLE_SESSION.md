# Example Session: Using the 10x Engineer Skill

This document shows how the skill works in practice, with Claude using the templates and examples to guide development.

## Scenario 1: Implementing a New Feature

### User Request
```
User: "I need to add a caching layer for our API to improve performance"
```

### Claude's Response (with 10x skill active)

```
I'll help you add caching following 10x principles. Let me ask a few questions first:

1. What scale are we dealing with? (requests/second, data size)
2. What's the actual performance problem? (Have you measured it?)
3. Is this at API boundaries or internal functions?

Before we over-engineer, let's apply the principle: start simple, measure, then optimize.
```

### User Provides Context
```
User: "We're getting 100 req/s, DB CPU is at 80%. User profile queries are 60% of load."
```

### Claude's Approach

```
Good - you've measured the problem. Let's implement simple Redis caching for user profiles.

I'm referencing examples/patterns.md - we'll avoid the over-engineered approach
(complex cache abstraction) and keep it simple.

Here's the approach:

1. Add Redis with simple get/set
2. 5-minute TTL (profiles rarely change)
3. Invalidate on updates
4. Graceful DB fallback

[Implements simple solution...]

Let's document this decision using templates/decision-log.md since we chose
Redis over other options. This helps the team understand the trade-offs.

[Creates decision log entry...]
```

---

## Scenario 2: Code Review

### User Request
```
User: "Can you review this PR?" [shares code]
```

### Claude's Response (with 10x skill active)

```
I'll review this using the code review checklist from templates/code-review-checklist.md

🔴 **Must Fix (Blocking)**:
- Line 45: SQL query vulnerable to injection. Use parameterized queries.
  [specific fix suggestion]

🟡 **Should Fix**:
- Line 78: This error handling at system boundary should validate email format
  Current: Just checks if email exists
  Suggested: Validate format with regex or library

🟢 **Nice to Have (Not blocking)**:
- Line 120: Could simplify this nested if-else with early returns
  (See examples/patterns.md - "Prefer Flat Over Nested" section)
- Line 200: Variable name `data` is generic - `userData` would be clearer

✨ **Praise**:
- Great job using early returns in the authentication flow (lines 30-40)!
- Nice comprehensive tests covering edge cases

**Decision**: Request changes due to the security issue. Once that's fixed,
approve with the other items as suggestions.

The code is "good enough" aside from the security fix - we shouldn't block
on the nice-to-haves.
```

---

## Scenario 3: Should I Abstract This?

### User Request
```
User: "I have two similar functions for fetching user data and post data.
Should I create a generic fetcher?"
```

### Claude's Response (with 10x skill active)

```
Let me apply the decision tree from QUICK_REFERENCE.md:

Do you have 3+ real use cases right now?
├─ You have: 2 (user data, post data)
└─ No → Keep it simple, wait for third use case

**Recommendation**: Don't abstract yet.

Following the "three strikes rule" - wait until you have a third similar
function, then extract the pattern. Two similar functions is better than
a premature abstraction.

See examples/patterns.md "Pattern 3: Abstraction" for examples of:
❌ Premature abstraction (for 1-2 cases)
✅ Simple until third use case

If you add a third similar function (say, fetching comments), THEN extract:

```typescript
async function fetchApi<T>(endpoint: string): Promise<T> {
  const response = await api.get<T>(endpoint)
  return response.data
}
```

But for now, two inline functions are clearer and simpler.
```

---

## Scenario 4: Creating a Pull Request

### User Request
```
User: "I'm done with the caching implementation. Help me create a PR."
```

### Claude's Response (with 10x skill active)

```
Great! Let's create a comprehensive PR description using templates/pr-template.md

First, let me check what changed:
[Runs git status and git diff]

Based on your changes, here's a PR description following the template:

---

## What does this PR do?

Adds Redis caching layer for user profile queries to reduce database load
during peak hours.

## Why are we doing this?

Fixes #342 - Database CPU spiking to 80% during peak traffic (8-10am).
Profile queries account for 60% of DB load. User profiles rarely change,
making them ideal for caching.

## How did you implement it?

- Added Redis client with connection pooling
- Cache user profiles for 5 minutes (TTL)
- Invalidate cache on profile updates via event listener
- Graceful fallback to DB if Redis unavailable
- Following existing `CacheService` pattern (no new abstractions)

Key decision: 5-minute TTL balances freshness vs hit rate. Analysis showed
95% of users don't update profiles within 5 minutes of viewing.

## What's the impact?

- **Users**: Faster profile loads (200ms → 50ms avg), no behavior changes
- **Performance**: Reduces DB queries by ~70% for profile endpoint
- **Dependencies**: Added `ioredis@5.3.0` (well-maintained, 12k stars)
- **Breaking changes**: None

## How can reviewers test this?

1. Start Redis: `docker-compose up redis`
2. Load profile: `http://localhost:3000/profile/123`
3. Check cache: `redis-cli KEYS user:profile:*`
4. Update profile and verify cache invalidation
5. Stop Redis and verify DB fallback works

## Checklist

- [x] Tests added (unit + integration)
- [x] Documentation updated (Redis setup in README)
- [x] No breaking changes
- [x] Edge cases considered (Redis down, concurrent updates)

---

This description follows 10x principles:
✅ Makes reviewers' job easy (clear testing steps)
✅ Documents decisions (5-min TTL reasoning)
✅ Shows trade-offs (performance vs complexity)
✅ Saves team time (10 min writing = 60 min saved in review)

Ready to create the PR with this description?
```

---

## Scenario 5: Refactoring Decision

### User Request
```
User: "This UserService class is 800 lines. Should I refactor it?"
```

### Claude's Response (with 10x skill active)

```
Let me apply the decision tree from QUICK_REFERENCE.md:

Is it blocking progress or causing frequent bugs?
├─ Ask: Is the size causing actual problems?

**Key questions**:
1. Are you frequently breaking things when changing this file?
2. Do new team members struggle to understand it?
3. Is it blocking feature work?

If YES to any: Refactor
If NO: Ship what you have, refactor when it becomes a real problem

**Current situation**: 800 lines is large but not automatically bad.

**10x principle**: Don't refactor just because code "feels messy." Refactor
when there's a real cost: bugs, confused teammates, or blocked progress.

If you do refactor:
- See examples/patterns.md "Refactoring PRs" guidance
- Keep behavior identical (no new features mixed in)
- Verify with tests that nothing changed
- Document WHY you refactored

For an 800-line service, common splits:
- By responsibility (auth, profile, preferences)
- By layer (service, repository, validation)

But only if there's a real problem to solve, not theoretical cleanliness.
```

---

## Key Takeaways

The 10x Engineer skill helps Claude:

1. **Ask better questions** before implementing (measure first!)
2. **Reference practical templates** (PR descriptions, code reviews, decision logs)
3. **Show code examples** from patterns.md (simple vs over-engineered)
4. **Apply decision trees** from QUICK_REFERENCE.md (should I abstract?)
5. **Encourage team thinking** (save reviewers time, document decisions)
6. **Favor simplicity** (three strikes rule, ship working code)

## How Templates Are Used

- **PR Template**: Structures comprehensive PR descriptions
- **Code Review Checklist**: Categorizes issues (blocking vs suggestions)
- **Decision Log**: Documents architectural choices
- **Patterns**: Shows concrete examples of principles
- **Quick Reference**: Provides daily decision guidance

## The 10x Multiplier

Instead of just writing code, Claude helps you:
- Make decisions that help the whole team
- Document for future teammates
- Review effectively (fast approvals, catch real issues)
- Avoid over-engineering
- Ship with confidence

That's the 10x effect: making the team 10x better, not just yourself 1.5x faster.
