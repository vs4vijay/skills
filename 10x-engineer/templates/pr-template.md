# Pull Request Template

A good PR description helps reviewers understand your changes quickly and makes your team more effective.

## Template

```markdown
## What does this PR do?

[1-2 sentence summary of what changed and why]

## Why are we doing this?

[Link to issue, ticket, or brief context about the problem being solved]

## How did you implement it?

[Brief technical overview - major approach, key decisions]

## What's the impact?

- **Users**: [How does this affect end users? None/Positive/Breaking]
- **Performance**: [Any performance implications? Measured if relevant]
- **Dependencies**: [New dependencies added? Why?]
- **Breaking changes**: [Yes/No - if yes, migration path?]

## How can reviewers test this?

1. [Step-by-step instructions]
2. [What to look for]
3. [Edge cases to verify]

## Screenshots/Recordings

[If UI changes, add before/after screenshots or video]

## Checklist

- [ ] Tests added/updated
- [ ] Documentation updated
- [ ] No breaking changes (or migration path documented)
- [ ] Reviewed my own code
- [ ] Edge cases considered

## Questions for reviewers

[Any specific areas you want feedback on? Architectural decisions? Trade-offs?]

---
<!--
10x tip: The easier you make it for reviewers, the faster you ship.
Spend 10 minutes writing a good description to save the team 60 minutes of confusion.
-->
```

## Example: Good PR Description

```markdown
## What does this PR do?

Adds Redis caching layer for user profile queries to reduce database load during peak hours.

## Why are we doing this?

Fixes #342 - Database CPU spiking to 90% during morning login rush (8-9am).
Profile queries account for 60% of DB load and user data rarely changes.

## How did you implement it?

- Added Redis client with connection pooling
- Cache user profiles for 5 minutes (TTL)
- Invalidate on profile updates via event listener
- Graceful fallback to DB if Redis is down
- Used existing `CacheService` pattern (no new abstractions)

Key decision: 5-minute TTL balances freshness vs cache hit rate. Analysis showed 95% of users don't update profiles within 5 min of viewing.

## What's the impact?

- **Users**: Faster profile loads (200ms → 50ms avg), no behavior changes
- **Performance**: Reduces DB queries by ~70% for profile endpoint
- **Dependencies**: Added `ioredis@5.3.0` (well-maintained, 12k stars)
- **Breaking changes**: None

## How can reviewers test this?

1. Start Redis: `docker-compose up redis`
2. Load profile page: `http://localhost:3000/profile/123`
3. Check Redis: `redis-cli KEYS user:profile:*` (should see cached entry)
4. Update profile (change bio)
5. Verify cache invalidated and new data shows immediately
6. Stop Redis and verify app still works (DB fallback)

## Screenshots/Recordings

Before: [screenshot showing 200ms response time]
After: [screenshot showing 50ms response time]

Grafana: [dashboard showing DB load reduction]

## Checklist

- [x] Tests added/updated (unit + integration)
- [x] Documentation updated (added Redis setup to README)
- [x] No breaking changes
- [x] Reviewed my own code
- [x] Edge cases considered (Redis down, TTL expiry, concurrent updates)

## Questions for reviewers

1. Is 5-minute TTL reasonable or should it be configurable?
2. Should we add metrics for cache hit rate? (I can add in follow-up)

---
Performance benchmarks ran on staging with production-like load.
```

## Example: Bad PR Description (Avoid This)

```markdown
## What does this PR do?

Added caching

## Why?

Performance

## Checklist

- [x] Done
```

**Why this is bad:**
- No context (what kind of caching? where? why?)
- Can't review effectively without reading all the code
- No testing instructions
- No impact analysis
- Forces reviewers to figure out everything themselves

## 10x Principles in PR Descriptions

### 1. Make Reviewers' Jobs Easy
A great PR description:
- Answers questions before they're asked
- Provides testing instructions
- Explains non-obvious decisions
- Links to relevant context

**Time invested**: 10 minutes
**Time saved for team**: 30-60 minutes (3-6 reviewers × 10-20 min each)

### 2. Document Decisions
Your PR description is documentation. Future you (debugging at 2am) will thank you for explaining why you chose approach A over B.

### 3. Communicate Trade-offs
Be honest about limitations:
- "This doesn't handle edge case X - will address in #456"
- "Added dependency Y because Z - considered alternatives..."
- "Small performance cost acceptable for better maintainability"

### 4. Show, Don't Just Tell
- Screenshots for UI changes
- Benchmarks for performance changes
- Examples for API changes
- Logs for debugging improvements

### 5. Invite Specific Feedback
Instead of: "Please review"
Try: "Does the 5-minute TTL make sense? Should we make it configurable?"

This guides reviewers to high-value feedback.

## Tips

### For Small PRs
Keep it brief but informative:
```markdown
## What & Why
Fixes typo in README header (GitHub → GitHub)

No functional changes.
```

### For Large PRs
Break it down:
```markdown
## Implementation Overview

This PR has three main parts:

1. **Database schema** (`migrations/`) - Adds caching tables
2. **Cache service** (`src/cache/`) - Redis wrapper with fallback
3. **Integration** (`src/routes/`) - Uses cache in profile routes

Recommend reviewing in that order.
```

### For Refactoring PRs
Explain the motivation clearly:
```markdown
## Why refactor?

The `UserService` class had grown to 1500 lines with 20+ methods.
Making changes required understanding all 20 methods to avoid breaking things.

This refactor splits it into 4 focused services:
- `UserAuthService` - authentication logic
- `UserProfileService` - profile management
- `UserPreferencesService` - settings
- `UserRepository` - database operations

**No behavior changes** - purely structural. Tests verify identical behavior.
```

## Common Mistakes

❌ **Too vague**: "Fixed stuff"
✅ **Specific**: "Fixed null pointer when user has no profile image"

❌ **Code dump**: Just listing changed files
✅ **Summary**: Explain what changed and why

❌ **Assuming context**: "Implements the thing we discussed"
✅ **Explicit**: "Implements JWT auth as discussed in #123"

❌ **No testing help**: "Please test"
✅ **Clear steps**: "Test by: 1. Login, 2. Navigate to..."

## Remember

Your PR description is a force multiplier:
- **Good description** = Fast reviews, quick merge, shared knowledge
- **Bad description** = Slow reviews, back-and-forth questions, blocked team

Invest 10 minutes in a great description to save your team hours.

That's 10x thinking.
