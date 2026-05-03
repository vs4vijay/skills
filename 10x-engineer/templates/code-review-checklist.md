# Code Review Checklist

A 10x engineer reviews code to help the team ship faster with higher quality - not to showcase expertise or enforce personal preferences.

## The 10x Review Mindset

**Approve "good enough"**: Don't block on style preferences or micro-optimizations. Focus on:
- Correctness (does it work?)
- Security (any vulnerabilities?)
- Maintainability (can the team understand and change it?)

**Suggest, don't demand**: Unless it's a bug, security issue, or violates team standards, phrase feedback as suggestions.

**Praise good solutions**: Reinforce positive patterns. "Nice approach with X!" helps the team learn.

**Be timely**: A review in 1 hour is better than a perfect review in 2 days. Blocked teammates can't ship.

## Quick Review Checklist

Use this for fast, effective reviews:

### 🔴 Must Fix (Block merge)
- [ ] Security vulnerabilities (SQL injection, XSS, exposed secrets)
- [ ] Data loss or corruption risks
- [ ] Breaking changes without migration path
- [ ] Tests fail or are missing for critical paths
- [ ] Clearly incorrect logic

### 🟡 Should Fix (Request changes, but use judgment)
- [ ] Performance issues (measured, not theoretical)
- [ ] Poor error handling at boundaries (user input, external APIs)
- [ ] Unclear/misleading naming
- [ ] Missing edge case handling for likely scenarios
- [ ] Duplicated code that should be extracted (3+ instances)

### 🟢 Nice to Have (Comment/Suggest only)
- [ ] Alternative approaches to consider
- [ ] Minor style inconsistencies
- [ ] Opportunities for future optimization
- [ ] Educational comments about patterns

## Detailed Review Guide

### 1. Understand First
- [ ] Read the PR description to understand goals
- [ ] Understand why this change is needed
- [ ] Check what problem it solves

**Don't**: Start commenting before you understand the context.

### 2. Check Correctness
- [ ] Does the code do what the PR says?
- [ ] Are there obvious bugs or logic errors?
- [ ] Are edge cases handled?
- [ ] Do tests cover the new behavior?

**Ask yourself**: "What could break with this code?"

### 3. Security Review
- [ ] Any user input properly validated/sanitized?
- [ ] SQL queries use parameterization?
- [ ] Secrets/credentials hardcoded?
- [ ] Authentication/authorization correct?
- [ ] File uploads restricted properly?
- [ ] XSS vulnerabilities in user-generated content?

**Default to paranoid** at system boundaries.

### 4. Maintainability
- [ ] Can other team members understand this?
- [ ] Is complexity justified for the problem?
- [ ] Are names clear and descriptive?
- [ ] Is it consistent with existing patterns?

**Don't block on**: Your preferred style unless it hurts readability.

### 5. Performance
- [ ] Any obvious performance issues (N+1 queries, memory leaks)?
- [ ] Blocking operations that should be async?
- [ ] Expensive operations in loops?

**Only flag if**: Performance impact is measurable and significant.

### 6. Tests
- [ ] Do tests verify the actual behavior?
- [ ] Are critical paths tested?
- [ ] Do tests fail if code is broken?

**Don't require**: Tests for every trivial helper or 100% coverage.

## How to Give Feedback

### Good Feedback Examples

✅ **Specific and actionable**:
```
This could cause a null pointer exception if user.profile is undefined.
Consider: const name = user.profile?.name ?? 'Unknown'
```

✅ **Explain the why**:
```
Using .find() here will iterate the entire array even after finding a match.
.some() will short-circuit and be faster for large arrays.
```

✅ **Suggest, don't demand**:
```
Minor: Consider extracting this validation logic into a helper function
since it's used in 3 places. Not blocking though.
```

✅ **Praise good work**:
```
Nice use of early returns to reduce nesting! Much more readable.
```

✅ **Ask questions**:
```
Question: Why did we choose approach X over Y? Want to understand
the trade-off for future reference.
```

### Bad Feedback Examples

❌ **Vague**:
```
This doesn't look right.
```
Better: "This will throw an error if X is undefined. Should we add a null check?"

❌ **Nitpicky without value**:
```
Use const instead of let here.
```
Better: Let linters handle this. Focus on logic, not formatting.

❌ **Demanding without reasoning**:
```
Change this to use pattern X.
```
Better: "Have you considered pattern X? It might be clearer because..."

❌ **Bike-shedding**:
```
Rename this from 'userData' to 'userInformation'.
```
Better: Skip this unless the name is actually confusing.

❌ **Perfectionism**:
```
This could be optimized to be 5% faster by...
```
Better: Only mention if the performance gain is meaningful (measured).

## Review Categories Guide

### 🛑 Block (Request Changes)

**Use when**:
- Security vulnerability exists
- Data could be lost or corrupted
- Breaking change without migration
- Clearly incorrect logic
- Tests don't pass

**Example**:
```
🛑 This SQL query is vulnerable to injection. User input must be
parameterized. See: [link to docs]
```

### 💭 Question (Comment)

**Use when**:
- You don't understand the approach
- Trade-offs aren't clear
- You want to learn
- Suggesting alternative (not demanding)

**Example**:
```
💭 Why did we choose a 5-minute cache TTL? Just curious about
the reasoning - not blocking.
```

### 💡 Suggestion (Comment)

**Use when**:
- There's a better pattern to consider
- Code could be clearer
- Minor improvement possible
- Not critical enough to block

**Example**:
```
💡 You could simplify this with optional chaining:
user?.profile?.name ?? 'Unknown'

Not blocking - current code works fine.
```

### ✨ Praise (Comment)

**Use when**:
- Author did something well
- Good pattern to reinforce
- Clever solution
- Want to encourage teammate

**Example**:
```
✨ Great job extracting this into a reusable hook! Other components
can benefit from this.
```

### 📝 Nitpick (Comment)

**Use rarely** - only if it genuinely helps readability:
```
📝 Nitpick: Typo in comment "recieve" → "receive"
```

## Anti-Patterns to Avoid

❌ **Reviewing to show off**: "I would have used a monadic functor here..."

❌ **Blocking on preferences**: "I prefer X style" (use linters, not reviews)

❌ **Redesigning in review**: "This whole approach is wrong, rewrite it"
   (Should have been caught in design phase)

❌ **Perfectionism**: Blocking until everything is flawless

❌ **Slow reviews**: Taking days when teammate is blocked

❌ **Only criticizing**: Never acknowledging good work

❌ **Bike-shedding**: Debating trivial details while missing real issues

## The 10x Review Process

1. **Fast first pass** (5 min): Skim to understand scope and approach
2. **Security check** (5 min): Look for vulnerabilities
3. **Logic review** (10 min): Check correctness, edge cases
4. **Suggest improvements** (5 min): Non-blocking suggestions
5. **Approve or request changes**: Clear about what's blocking vs nice-to-have

**Total time**: ~30 minutes for typical PR

## Special Cases

### Refactoring PRs
- Verify tests prove no behavior change
- Check for breaking changes in public APIs
- Look for accidentally deleted functionality

### Performance PRs
- Request benchmarks (before/after)
- Verify improvements are measured, not theoretical
- Check for trade-offs (complexity vs speed)

### Large PRs (>500 lines)
- Ask for breakdown if possible
- Focus on architecture and high-level correctness
- Sample detailed review of critical sections
- Trust tests for rest

### First-time contributors
- Be extra welcoming and encouraging
- Explain the "why" behind feedback
- Point to docs and examples
- Don't overwhelm with minor issues

## Remember

**Good code reviews**:
- Unblock teammates quickly
- Catch real issues (security, bugs, data loss)
- Share knowledge bidirectionally
- Improve team standards over time
- Make everyone better

**Bad code reviews**:
- Block on personal preferences
- Focus on trivial style issues
- Take days to complete
- Discourage contributors
- Showcase reviewer's ego

Your goal: **Help the team ship better code faster**.

That's 10x reviewing.

## Quick Decision Tree

```
Is it a security vulnerability or data loss risk?
├─ Yes → 🛑 Request changes
└─ No → Will it cause bugs or break production?
    ├─ Yes → 🛑 Request changes
    └─ No → Is it unclear or hard to maintain?
        ├─ Significantly → 💭 Ask questions, suggest improvements
        └─ No or minor → ✅ Approve with suggestions

When in doubt: Approve and suggest improvements.
Perfectionism slows teams down.
```
