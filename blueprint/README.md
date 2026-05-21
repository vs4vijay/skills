# Blueprint

**Version**: 1.0.0
**Status**: ✅ Ready to use

A Claude Code skill that creates comprehensive technical design documents. Claude acts as a senior technical architect who transforms requirements into structured designs covering architecture, APIs, database schemas, security, performance, deployment, and testing.

## What is This?

The Blueprint skill helps you bridge the gap between requirements and implementation by creating thorough technical design documents.

By activating this skill, Claude will:
- Design system architecture with clear component boundaries
- Specify API contracts with request/response formats
- Model database schemas with relationships and indexes
- Address security, performance, and scaling considerations
- Plan deployment strategies with rollout phases
- Define testing strategies and monitoring approaches
- Document trade-offs and design decisions

Think of it as having a senior technical architect who creates the blueprint before you start building.

## Why Use This?

**The Problem**: Developers often jump straight from requirements to code, only to discover:
- "We didn't think about how this scales"
- "The database schema doesn't support this use case"
- "We need to refactor the API design"
- "Security team found issues we should have caught"
- "Our deployment strategy caused downtime"

**The Solution**: Spend time designing upfront. A good design doc:
- Reveals architectural issues before implementation
- Aligns the team on approach
- Documents decisions for future engineers
- Reduces costly refactoring
- Makes implementation smoother

**Real Impact**:
- ✅ Catch architectural issues early
- ✅ Align team on technical approach
- ✅ Clear contracts between components
- ✅ Security and performance considered upfront
- ✅ Safer deployments with planned rollouts
- ✅ Better onboarding for new engineers

## When to Use

**Great for:**
- 🏗️ Significant new features or systems
- 🔄 Major refactoring or migrations
- 🌐 API design and integration
- 💾 Database schema changes
- 🚀 Complex deployments
- 👥 Features multiple engineers will work on

**Skip for:**
- Simple bug fixes
- Trivial features (< 1 day of work)
- Quick prototypes or experiments
- When user says "just implement it"
- Code cleanup or minor refactoring

## How to Use

### Automatic Activation

Claude will automatically use this skill when you request a design document.

Example:
```
You: "Create a technical design doc for a payment processing system"

Claude: [Activates Blueprint skill]
I'll create a comprehensive technical design for the payment processing system.

# Payment Processing System - Technical Design

## 1. Overview & Context

**One-Liner**: Secure, scalable payment processing with support for
credit cards, digital wallets, and subscription billing.

**Problem Statement**: Current payment flow is synchronous, times out
for slow payment gateways, lacks retry logic...

[Continues with full design doc]
```

### Explicit Activation

You can explicitly request this skill:

```
You: "Use Blueprint to design this feature"
You: "Create an architecture doc for the notification system"
You: "Design this API before we implement it"
```

## What You'll Get

### Comprehensive Design Document

A structured design covering:

1. **Overview & Context**
   - Problem statement, goals, non-goals
   - Background and context

2. **System Architecture**
   - Component diagrams
   - Data flow
   - Integration points
   - Technology choices

3. **API Design**
   - Endpoints and contracts
   - Authentication/authorization
   - Error handling
   - Versioning

4. **Database Schema**
   - Tables/collections
   - Relationships and indexes
   - Migration strategy
   - Data retention

5. **Security Considerations**
   - Auth/authz approach
   - Data protection
   - Compliance requirements
   - Audit logging

6. **Performance & Scaling**
   - Performance targets
   - Bottlenecks and caching
   - Scaling strategy
   - Monitoring

7. **Error Handling & Edge Cases**
   - Error scenarios
   - Retry logic
   - Idempotency
   - Circuit breakers

8. **Deployment & Rollout Strategy**
   - Rollout phases
   - Feature flags
   - Rollback plan
   - Zero-downtime deployment

9. **Monitoring & Observability**
   - Metrics and logs
   - Alerts and dashboards
   - SLIs/SLOs

10. **Testing Strategy**
    - Unit, integration, E2E tests
    - Load testing
    - Security testing

11. **Open Questions & Risks**
    - Unresolved questions
    - Technical risks
    - Mitigation strategies

### Clear Diagrams

ASCII diagrams that explain architecture:

```
┌─────────────┐
│   Browser   │
└──────┬──────┘
       │ HTTPS
       ↓
┌─────────────┐
│   Web App   │ (React)
└──────┬──────┘
       │ REST API
       ↓
┌─────────────────────┐
│  API Gateway        │
│  - Auth             │
│  - Rate Limiting    │
└──────┬──────────────┘
       │
       ↓
┌──────────────────────┐
│  Payment Service     │
└──────────────────────┘
```

### Design Decisions

Not just facts - explanations of WHY:

```
**Technology Choice: PostgreSQL**

Why:
- ACID guarantees critical for payment data
- Strong consistency over eventual consistency
- Team has deep PostgreSQL expertise
- Proven at our scale (1M transactions/day)

Alternatives Considered:
- MongoDB: Rejected (need ACID for payments)
- DynamoDB: Rejected (complex queries, team unfamiliar)

Trade-offs Accepted:
- Vertical scaling limits (acceptable for current scale)
- More expensive than NoSQL (acceptable for data integrity)
```

## Examples

### Example 1: Payment System

**You**: "Design a payment processing system that handles credit cards and subscriptions"

**Claude** (with Blueprint):
```markdown
# Payment Processing System - Technical Design

## 1. Overview & Context

**One-Liner**: Secure, scalable payment processing with support for
credit cards, digital wallets, and subscription billing.

**Problem**: Current payment flow is synchronous, times out for slow
payment gateways, lacks retry logic, doesn't support subscriptions.

**Goals**:
- Process 1000 payments/hour with <3s latency
- 99.9% successful payment rate
- PCI-DSS compliant
- Support one-time and recurring payments

## 2. System Architecture

┌─────────┐     ┌─────────────┐     ┌────────────────┐
│ Browser │────>│ API Gateway │────>│Payment Service │
└─────────┘     └─────────────┘     └────────┬───────┘
                                              │
                                              ↓
                                    ┌─────────────────┐
                                    │   Stripe API    │
                                    │   PostgreSQL    │
                                    └─────────────────┘

**Components**:
- API Gateway: Auth, rate limiting, routing
- Payment Service: Business logic, Stripe integration
- PostgreSQL: Payment records, customer data
- Stripe API: PCI-compliant payment processing

[Continues with detailed design...]
```

### Example 2: API Design

**You**: "Design the API for a task management system"

**Claude** (with Blueprint):
```markdown
# Task Management API - Design Document

## API Design

### POST /api/v1/tasks

Create a new task.

**Authentication**: Bearer token (JWT)

**Request**:
```json
{
  "title": "Review pull request",
  "description": "Review PR #123",
  "due_date": "2026-05-25",
  "priority": "high",
  "assignee_id": "user_abc"
}
```

**Response** (201 Created):
```json
{
  "id": "task_xyz",
  "title": "Review pull request",
  "status": "todo",
  "created_at": "2026-05-21T10:30:00Z",
  "created_by": "user_123"
}
```

**Error Response** (400 Bad Request):
```json
{
  "error": {
    "code": "invalid_due_date",
    "message": "Due date must be in the future",
    "param": "due_date"
  }
}
```

[Continues with all endpoints, error handling, rate limiting...]
```

### Example 3: Database Design

**You**: "Design the database schema for a blogging platform"

**Claude** (with Blueprint):
```markdown
# Blogging Platform - Database Schema

## Schema Design

### Table: posts

| Column      | Type         | Constraints              | Description           |
|-------------|--------------|--------------------------|----------------------|
| id          | UUID         | PRIMARY KEY              | Unique post ID       |
| author_id   | UUID         | FOREIGN KEY, NOT NULL    | References users.id  |
| title       | VARCHAR(200) | NOT NULL                 | Post title           |
| slug        | VARCHAR(200) | UNIQUE, NOT NULL         | URL-friendly slug    |
| content     | TEXT         | NOT NULL                 | Post content (MD)    |
| status      | VARCHAR(20)  | NOT NULL                 | draft, published     |
| published_at| TIMESTAMP    | NULL                     | Publication date     |
| created_at  | TIMESTAMP    | NOT NULL, DEFAULT NOW()  | Creation timestamp   |

**Indexes**:
- idx_posts_author_id (author_id) - Author's posts
- idx_posts_slug (slug) - URL lookups
- idx_posts_published_at (published_at DESC) - Recent posts
- idx_posts_status (status) - Filter by status

**Relationships**:
- posts.author_id → users.id (many-to-one)
- posts.id ← comments.post_id (one-to-many)
- posts.id ← post_tags.post_id (many-to-many via junction)

[Continues with all tables, relationships, migration strategy...]
```

## Templates Included

The skill includes comprehensive templates:

- **Technical Design Doc** (`templates/technical-design-doc.md`)
  Full design doc structure with all 11 sections

- **API Contract** (`templates/api-contract.md`)
  API-first design template

- **Database Schema** (`templates/database-schema.md`)
  Data modeling and schema design template

- **Rollout Strategy** (`templates/rollout-strategy.md`)
  Deployment and rollout planning template

## Design Document Structure

Every design doc includes:

1. **Overview & Context** - What and why
2. **System Architecture** - Components and data flow
3. **API Design** - Contracts and authentication
4. **Database Schema** - Tables, relationships, indexes
5. **Security Considerations** - Auth, encryption, compliance
6. **Performance & Scaling** - Bottlenecks and caching
7. **Error Handling & Edge Cases** - What can go wrong
8. **Deployment & Rollout Strategy** - How we ship safely
9. **Monitoring & Observability** - Metrics and alerts
10. **Testing Strategy** - Unit, integration, E2E, load tests
11. **Open Questions & Risks** - Unknowns and mitigation

Not all sections apply to every feature. Claude will include what's relevant.

## Communication Style

Blueprint creates design docs that are:

**Clear and Structured**
- Organized with headings, tables, diagrams
- Written for engineers, PMs, and stakeholders
- Avoids unnecessary jargon

**Actionable**
- Explains not just WHAT, but WHY and HOW
- Includes code examples and schemas
- Provides clear next steps

**Realistic**
- Calls out trade-offs and limitations
- Acknowledges risks and unknowns
- Designs for current needs, plans for future

**Visual**
- ASCII diagrams for architecture
- Tables for schema and API specs
- Code examples for clarity

## Skill Philosophy

### Inspired By

This skill embodies how senior technical architects work:

1. **Design before building** - Catch issues early
2. **Think holistically** - Architecture, data, security, deployment
3. **Document decisions** - Explain WHY, not just WHAT
4. **Balance thoroughness with pragmatism** - Don't over-engineer
5. **Collaborate** - Get feedback, iterate on design

### What It's NOT

- ❌ A bureaucratic checklist that slows progress
- ❌ Over-engineering for hypothetical scenarios
- ❌ Design docs nobody will read
- ❌ Prescriptive one-size-fits-all templates
- ❌ A replacement for implementation

### What It IS

- ✅ A roadmap that makes implementation smoother
- ✅ A way to align team on approach
- ✅ Documentation for current and future engineers
- ✅ A tool to catch issues before they become code
- ✅ A structured way to think through complexity

## Integration with Other Skills

Works great with:

- **Clarity**: Use Clarity to gather requirements, then Blueprint to design the solution
- **10x Engineer**: After design is done, implement with 10x principles
- **TDD Master**: Design tests based on the testing strategy
- **API Designer**: Focused API design before full system design

Typical workflow:
1. **Clarity**: Understand requirements through questions
2. **Blueprint**: Create technical design document
3. **10x Engineer**: Implement the design
4. **TDD Master**: Test the implementation

## Installation

### Via Claude Code

1. Clone this repository or copy the `blueprint` folder
2. Place in your Claude Code skills directory:
   ```bash
   cp -r blueprint ~/.claude/skills/
   ```
3. Claude will automatically discover and use the skill

### Configuration

Add to `.claude/settings.json`:
```json
{
  "skills": {
    "paths": [
      "~/.claude/skills"
    ]
  }
}
```

## Tips for Effective Use

### Do:
- ✅ Use after requirements are clear (after Clarity skill)
- ✅ Review and iterate on the design with your team
- ✅ Update the design doc as implementation progresses
- ✅ Use as reference during code reviews
- ✅ Archive for future engineers

### Don't:
- ❌ Create design docs for trivial features
- ❌ Over-engineer for hypothetical future scenarios
- ❌ Skip getting feedback from the team
- ❌ Treat design docs as unchangeable contracts
- ❌ Create docs that nobody will read

### Get the Most Value

After Claude creates a design doc:
1. **Review with team** - Get engineering, PM, security feedback
2. **Identify gaps** - What's missing? What needs more detail?
3. **Iterate** - Update based on feedback
4. **Use during implementation** - Reference when building
5. **Update as you learn** - Implementation always teaches you something
6. **Archive** - Future engineers will thank you

## Real-World Success Stories

### Before Blueprint:
```
Team: "Let's build a notification system"
[6 weeks later]
Team: "We need to refactor - didn't consider:
  - How to handle 10K notifications/minute
  - Database indexes for fast lookups
  - Retry logic for failed deliveries
  - Monitoring for delivery success rate"
Result: 3 weeks of refactoring 🚨
```

### After Blueprint:
```
Team: "Let's build a notification system"
[Creates design doc with Blueprint]
Design reveals:
  - Need message queue for scale
  - Database indexes planned upfront
  - Retry strategy with exponential backoff
  - Monitoring and alerting defined

Team builds it right the first time ✅
```

## Contributing

Found this skill helpful? Ways to contribute:

- **Share examples** - Real design docs from your projects
- **Improve templates** - Better structures for specific domains
- **Add patterns** - Common architectural patterns
- **Report issues** - What's missing? What's not helpful?

See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

## Resources

- [SKILL.md](SKILL.md) - Full instructions Claude follows
- [Templates](templates/) - Design doc templates
- [Examples](examples/) - Real-world design doc examples

## License

MIT License - See [LICENSE](../LICENSE) for details

## Feedback

This skill is designed to make your implementation smoother. If design docs feel:
- ❌ Too lengthy / overwhelming
- ❌ Missing critical sections
- ❌ Over-engineered for simple features

Please open an issue! The goal is to provide helpful design, not bureaucracy.

---

**Remember**: Good design documents make implementation faster and reduce costly refactoring. This skill helps you design systems that are secure, scalable, and maintainable from day one. 🏗️
