# Question Patterns & Real-World Examples

This document shows real-world examples of how to ask effective requirements questions, organized by scenario.

---

## Pattern 1: The "Simple" Feature Request

### Scenario
User: "Add a download button"

### ❌ Bad Response (No Questions)
"Sure, I'll add a download button!"
[Implements without understanding]

**Result**: Button downloads wrong format, doesn't handle large files, no security checks.

### ✅ Good Response (Strategic Questions)

```
Before I add the download functionality, let me make sure I build this right:

**Core Questions:**
1. What are we downloading? (specific data, report, file?)
2. What format? (CSV, JSON, PDF, Excel?)
3. Expected file size? (100KB or 100MB?)
   - This affects whether we need async processing

4. Who can download? (authentication/authorization requirements)
5. Any sensitive data in the download?
   - This affects audit logging and access controls

**Trade-off:**
For small files (<10MB), we can do direct browser download (quick to implement).
For large files, we should do async generation + email notification (prevents timeouts).

Based on your expected usage, I recommend [X]. Thoughts?
```

**Why This Works**:
- Uncovers format requirements (avoid rework)
- Identifies scale concerns (prevent production issues)
- Surfaces security considerations (avoid vulnerabilities)
- Proposes solution with clear rationale

---

## Pattern 2: The Ambiguous Improvement

### Scenario
User: "Improve the search"

### ❌ Bad Response
"I'll optimize the search algorithm!"
[Makes random improvements without understanding actual problem]

### ✅ Good Response

```
Let's make sure I improve the right things. A few key questions:

**Understanding the Problem:**
1. What specific issues are users reporting?
   - Too slow?
   - Wrong results?
   - Missing features?

2. What searches are most common?
   - This tells me what to optimize for

**Technical Direction:**
3. Current search volume? (searches per hour)
4. Data size? (how many records being searched)
   - This determines if we need dedicated search infrastructure

5. Should it handle typos/fuzzy matching?
   - "jonh" finds "john"
   - This significantly affects complexity

6. Any ranking beyond relevance?
   - By date, popularity, user preferences?

**Recommendation:**
Based on your scale:
- If <1000 searches/hour: Optimize current Postgres full-text search
- If >1000/hour or need advanced features: Move to Elasticsearch

Which scenario fits your usage?
```

**Why This Works**:
- Identifies actual problem (not assumed problem)
- Gathers data to make informed technical decision
- Proposes different solutions based on scale
- Clear trade-offs between approaches

---

## Pattern 3: The Hidden Complexity

### Scenario
User: "Add social authentication"

### ❌ Bad Response
"I'll add Google OAuth!"
[Implements basic OAuth without considering edge cases]

**Result**: Users can't link multiple accounts, existing accounts don't migrate, no Apple sign-in even though it's required for App Store.

### ✅ Good Response

```
Social auth sounds great! Before implementing, let me make sure we handle this well:

**Provider Strategy:**
1. Which providers? (Google, GitHub, Apple, Facebook?)
   - Apple is required for iOS apps
   - Different providers have different OAuth flows

2. Just one provider or multiple?
   - Affects initial scope and complexity

**Account Management:**
3. Can users link multiple auth methods to one account?
   - Example: Sign in with Google OR GitHub for same account
   - This is complex but often expected

4. What happens to existing email/password users?
   - Can they add social auth?
   - Migration strategy?

**Data & Privacy:**
5. Do we import profile data from provider? (name, photo, email)
   - Privacy implications
   - What if it changes?

6. Can users unlink a provider?
   - What if it's their only auth method?

**Implementation Options:**

**Option A - Simple (ships in 2-3 days)**
- One provider (Google)
- No account linking
- New users only
- Minimal profile sync

**Option B - Comprehensive (1-2 weeks)**
- Multiple providers
- Account linking & migration
- Full profile sync
- Unlink capability

Which aligns better with your timeline and requirements?
```

**Why This Works**:
- Surfaces edge cases around account management
- Identifies platform requirements (iOS requires Apple)
- Clarifies data handling
- Presents clear MVP vs full-featured options

---

## Pattern 4: The Performance-Critical Feature

### Scenario
User: "Add real-time dashboard with live metrics"

### ❌ Bad Response
"I'll add WebSockets for real-time updates!"
[Builds complex real-time system without understanding requirements]

### ✅ Good Response

```
Real-time dashboard - exciting! Let me understand the requirements to pick the right approach:

**Real-Time Requirements:**
1. How "real-time" do we need?
   - True real-time (sub-second updates)?
   - Near real-time (5-10 second delay acceptable)?
   - Pseudo real-time (30-60 second updates)?

2. Expected concurrent dashboard viewers?
   - 10 users or 1000 users?
   - This dramatically affects infrastructure

**Data & Scale:**
3. What metrics are we showing?
4. Where does data come from? (DB queries, external APIs, aggregations)
5. Can we pre-aggregate or must be live calculations?

**Technical Approaches:**

**Option A - Polling (Simple)**
- Dashboard fetches data every 30-60 seconds
- ✅ Simple, works for most cases
- ✅ Low infrastructure cost
- ⚠️ Not "true" real-time
- **Best if**: <100 concurrent users, 30s delay acceptable

**Option B - Server-Sent Events (Middle Ground)**
- Server pushes updates when data changes
- ✅ Feels real-time
- ✅ Simpler than WebSockets
- ⚠️ One-way only (server → client)
- **Best if**: Primarily displaying data, not heavy interaction

**Option C - WebSockets (Complex)**
- Full bidirectional real-time
- ✅ True real-time
- ✅ Supports interactions
- ⚠️ Complex infrastructure
- ⚠️ Higher costs at scale
- **Best if**: Sub-second updates required, bidirectional needed

**Recommendation:**
For most dashboards, Option A (polling every 30s) delivers great UX at 1/10th the complexity.

What's your latency requirement and expected user count?
```

**Why This Works**:
- Clarifies "real-time" definition (often misused term)
- Scales solution to actual needs
- Presents multiple approaches with clear trade-offs
- Recommends simpler solution (avoid over-engineering)

---

## Pattern 5: The Data Migration Feature

### Scenario
User: "Change how we store user preferences"

### ❌ Bad Response
"I'll update the schema!"
[Changes schema without migration plan, breaks production]

### ✅ Good Response

```
Changing the data model - important we do this safely. Key questions:

**Current State:**
1. How many existing users have preferences stored?
2. What's the current data format/structure?
3. Any code relying on the old structure?

**Migration Strategy:**
4. Can we migrate all at once or need gradual rollout?
5. Zero-downtime requirement?
6. Rollback plan if migration fails?

**Data Handling:**
7. What happens to preferences that don't fit new model?
8. Any validation needed during migration?
9. Do we need to keep old data for audit/compliance?

**Implementation Plan:**

**Phase 1: Dual-write**
- Write to BOTH old and new format
- Validates new format works
- Can rollback easily

**Phase 2: Migration**
- Backfill existing data to new format
- Run in background, no downtime

**Phase 3: Dual-read**
- Read from new format, fallback to old if needed
- Validates migration completeness

**Phase 4: Cleanup**
- Remove old format code
- Drop old columns/tables

This 4-phase approach is safer but takes ~2 weeks total.

Alternative: Direct migration (risky, but faster if data volume is small).

What's your user count and risk tolerance?
```

**Why This Works**:
- Identifies migration risk upfront
- Proposes safe, phased approach
- Has rollback plan
- Scales to data volume

---

## Pattern 6: The Integration Request

### Scenario
User: "Integrate with Stripe for payments"

### ❌ Bad Response
"I'll add Stripe!"
[Integrates without understanding payment flows, compliance, error handling]

### ✅ Good Response

```
Payment integration - critical we get this right. Essential questions:

**Payment Flow:**
1. One-time payments, subscriptions, or both?
2. Payment methods? (card, ACH, Apple Pay, etc.)
3. Multi-currency support needed?

**Business Logic:**
4. Refund handling? (full, partial, automatic)
5. Failed payment retry logic?
6. Trial periods / discounts / coupons?

**Compliance & Security:**
7. Are we PCI compliant?
   - If using Stripe Elements, we avoid PCI scope
8. Tax calculation needed? (Stripe Tax vs custom)
9. Invoice generation required?

**Error Handling:**
10. What happens if payment fails?
    - User experience?
    - Retry logic?
    - Grace period?

11. What if Stripe is down?
    - How do we handle webhook delays?

**Data & Reconciliation:**
12. Do we need to store payment history?
13. How do we handle webhook events?
14. Reconciliation process for accounting?

**Recommendation:**
Start with Stripe Checkout (hosted page) for MVP:
- ✅ PCI compliant out-of-box
- ✅ Handles 3D Secure
- ✅ Faster to implement
- ⚠️ Less customization

Later, migrate to Stripe Elements for custom UX if needed.

Thoughts on this phased approach?
```

**Why This Works**:
- Identifies compliance requirements (PCI is critical)
- Surfaces business logic complexity
- Proposes MVP approach that's compliant and fast
- Plans for error scenarios (payments fail often)

---

## Pattern 7: The "Just Add X" Request

### Scenario
User: "Just add a delete button"

### ❌ Bad Response
"Sure!"
[Adds button that permanently deletes data with no confirmation, no audit trail, no authorization check]

### ✅ Good Response

```
Got it - delete functionality. Quick questions to make sure we do this safely:

**User Experience:**
1. Should users confirm before deleting? (prevent accidents)
2. What should happen after delete? (redirect where?)
3. Any "undo" capability needed?

**Data & Relationships:**
4. What else is affected when we delete this?
   - Related records? (cascade delete or orphan?)
   - Files/assets? (S3 cleanup needed?)

5. Hard delete or soft delete?
   - Hard: Permanently removes from DB
   - Soft: Marks as deleted, can be recovered
   - **I recommend soft delete for audit trail**

**Authorization:**
6. Who can delete? (any user or just owner/admin?)
7. Can users delete other users' data?

**Audit & Compliance:**
8. Do we need to log who deleted what and when?
   - Often required for compliance

**Recommendation:**
- Soft delete with confirmation dialog
- Only owner/admin can delete
- Log deletion events
- Cascade to related records

This takes ~1 day. Alternative is hard delete with no audit (risky, but faster).

Which approach aligns with your requirements?
```

**Why This Works**:
- "Simple" delete has hidden complexity
- Identifies authorization and audit needs
- Recommends safer approach (soft delete)
- Fast to answer, prevents production issues

---

## Question Technique Patterns

### The Scenario Walk-Through
**Use when**: User flows are unclear

```
"Walk me through what happens when:
1. User clicks X
2. [Scenario happens]
3. What should the user see?"
```

### The Edge Case Probe
**Use when**: Happy path is clear, edge cases aren't

```
"I want to make sure we handle edge cases:
- What if [unlikely but possible scenario]?
- What happens when [failure condition]?
- Can [data] ever be null/empty/corrupted?"
```

### The Scale Question
**Use when**: Performance matters

```
"To pick the right approach:
- Expected volume? (10/day or 10,000/day?)
- Growth projection?
- Peak load vs average?"
```

### The Trade-Off Presentation
**Use when**: Multiple approaches exist

```
"I see three options:

Option A: [Simple]
- Pros: X, Y
- Cons: Z

Option B: [Complex]
- Pros: X, Y
- Cons: Z

Based on [context], I recommend [X]. Thoughts?"
```

### The Assumption Challenge
**Use when**: Something seems assumed

```
"Just to confirm my understanding:
- We're assuming [X] - is that always true?
- What if [assumption] doesn't hold?
- Are there scenarios where [exception]?"
```

---

## Anti-Pattern Examples

### ❌ The Question Wall
```
Bad: Asking 25 questions in a wall of text
Good: 4-8 grouped, high-impact questions
```

### ❌ The Obvious Question
```
Bad: "What technology stack should we use?"
      (already defined in codebase)

Good: Read the codebase first, ask about unknowns
```

### ❌ The Theoretical Question
```
Bad: "What if aliens attack the server?"
Good: "What if the API is down?" (realistic failure)
```

### ❌ The Judgemental Question
```
Bad: "Why would you want to do it that way?"
Good: "Help me understand the use case for this approach"
```

### ❌ The Stalling Tactic
```
Bad: Asking questions to avoid implementation
Good: Asking questions that change the implementation
```

---

## Summary: Great Questions

1. **Uncover hidden complexity** - "What happens if X?"
2. **Clarify ambiguity** - "When you say 'real-time', do you mean...?"
3. **Surface edge cases** - "Can this data ever be null?"
4. **Validate assumptions** - "We're assuming X - is that always true?"
5. **Explore trade-offs** - "Option A is faster but limited, Option B is comprehensive but complex"
6. **Align on priorities** - "Are we optimizing for speed or features?"
7. **Identify risks** - "I want to flag that this approach might..."

---

**Remember**: The goal isn't to ask clever questions. It's to build the right thing right.
