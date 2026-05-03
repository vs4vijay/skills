# Decision Log Template

Document important technical decisions to help your team understand the "why" behind your code.

## Why Keep a Decision Log?

- Helps future you remember why you made certain choices
- Prevents relitigating decisions that were already thoughtfully made
- Shares context with teammates who weren't involved
- Shows due diligence and reasoning
- Makes onboarding easier

## When to Document

Document decisions that:
- Affect team workflows or architecture
- Have significant trade-offs
- Went against common patterns (with good reason)
- Will seem unusual to future readers
- Took significant research or debate

## Template

```markdown
# Decision: [Short descriptive title]

**Date**: YYYY-MM-DD
**Status**: [Proposed | Accepted | Deprecated | Superseded]
**Deciders**: [List people involved]

## Context

[What's the issue we're facing? What constraints exist?]

## Decision

[What did we decide to do?]

## Alternatives Considered

### Option 1: [Name]
**Pros**:
- [Advantage 1]
- [Advantage 2]

**Cons**:
- [Disadvantage 1]
- [Disadvantage 2]

### Option 2: [Name]
[Same structure]

### Option 3: [Name]
[Same structure]

## Rationale

[Why did we choose this option over the others? What tipped the scales?]

## Consequences

**Positive**:
- [Good outcome 1]
- [Good outcome 2]

**Negative**:
- [Trade-off 1]
- [Trade-off 2]

**Neutral**:
- [Other impact 1]
- [Other impact 2]

## Implementation Notes

[Any specific implementation guidance or gotchas]

## Review Date

[Optional: When should we revisit this decision?]

## References

- [Link to relevant docs, RFCs, discussions]
```

## Example

```markdown
# Decision: Use PostgreSQL Instead of MongoDB for User Data

**Date**: 2026-04-15
**Status**: Accepted
**Deciders**: Engineering Team, Product Lead

## Context

We're building a new user management system and need to choose a database. We need:
- Strong data consistency for billing
- Complex relational queries (users, teams, permissions)
- ACID transactions
- Handle ~100K users in year 1

## Decision

Use PostgreSQL with a normalized schema.

## Alternatives Considered

### Option 1: MongoDB
**Pros**:
- Team has MongoDB experience
- Flexible schema for rapid iteration
- Good for unstructured data

**Cons**:
- Weak consistency guarantees for billing (unacceptable)
- Complex joins are painful
- No native ACID transactions (in 2026 version)

### Option 2: PostgreSQL
**Pros**:
- ACID transactions (critical for billing)
- Excellent for relational data
- Strong consistency
- Mature tooling and ecosystem
- Team can learn it

**Cons**:
- Less flexible schema
- Team learning curve

### Option 3: DynamoDB
**Pros**:
- Serverless, auto-scaling
- Low operational overhead

**Cons**:
- Poor fit for relational data
- Complex access patterns require denormalization
- Higher cost for our query patterns

## Rationale

PostgreSQL is the clear choice because:
1. Billing requires ACID transactions (non-negotiable)
2. Our data model is highly relational (users → teams → permissions)
3. We need complex queries that SQL handles elegantly
4. Learning curve is acceptable for the benefits

The MongoDB flexibility isn't worth the consistency trade-offs.

## Consequences

**Positive**:
- Data consistency guaranteed
- Complex queries are simple
- No billing bugs from eventual consistency

**Negative**:
- Team needs to learn PostgreSQL
- Schema changes require migrations (but Prisma helps)

**Neutral**:
- Need to provision/manage database (would be true for MongoDB too)

## Implementation Notes

- Use Prisma for type-safe queries and migrations
- Set up read replicas when we hit 50K users
- Index on email, team_id, and created_at

## Review Date

Q4 2026 - after 6 months in production

## References

- [Internal RFC: Database Selection](link)
- [PostgreSQL vs MongoDB benchmarks for our use case](link)
- [Billing system requirements doc](link)
```

## Tips

- **Be concise**: No need for essays. Bullet points are fine.
- **Focus on why**: The code shows what, the docs should explain why.
- **Update status**: Mark decisions as deprecated when you move on.
- **Link liberally**: Connect to related docs, PRs, and discussions.
- **Don't overthink it**: 15 minutes of documentation can save hours of confusion.

## Where to Store

- Small team: `docs/decisions/` in your repo
- Large team: Wiki or dedicated decision log system
- Personal: Keep a running log in your notes

## Remember

Good documentation helps your future self and your teammates. It's a 10x force multiplier.
