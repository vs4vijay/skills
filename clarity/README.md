# Clarity

**Version**: 1.0.0
**Status**: ✅ Ready to use

A Claude Code skill that brings clarity to feature requirements through strategic questioning. Claude acts as a principal engineer/CTO who asks insightful questions to deeply understand requirements before building.

## What is This?

The Clarity skill helps you avoid the #1 cause of wasted development time: building the wrong thing.

By activating this skill, Claude will:
- Ask insightful questions about features before implementing
- Surface edge cases and ambiguities early
- Explore trade-offs between different approaches
- Think about scale, security, and long-term maintainability
- Help you make better architectural decisions

Think of it as having a senior technical advisor who asks the questions you haven't thought of yet.

## Why Use This?

**The Problem**: Developers often start coding immediately when given a feature request, only to discover later:
- "Oh, we didn't handle the case where..."
- "Wait, should this work when the user is offline?"
- "I assumed X, but actually Y is true"
- "We need to refactor because we didn't consider..."

**The Solution**: Spend 10-15 minutes asking the right questions upfront. Save days of rework later.

**Real Impact**:
- ✅ Fewer "I wish I'd asked about that earlier" moments
- ✅ Better technical decisions with trade-offs clearly understood
- ✅ Reduced scope creep from hidden requirements
- ✅ Alignment between what you build and what's actually needed

## When to Use

**Great for:**
- 🎯 New feature requests ("Add X to the app")
- 🤔 Ambiguous requirements ("Make it better")
- 🏗️ Architectural decisions (choosing between approaches)
- 🔐 Critical features (auth, payments, data integrity)
- 📊 Features with business logic or complex UX

**Skip for:**
- Simple bug fixes
- Typos or trivial changes
- Well-specified tasks with clear acceptance criteria
- When you explicitly say "just build it"

## How to Use

### Automatic Activation

Claude will automatically use this skill when you request a feature and requirements need clarification.

Example:
```
You: "Add social authentication to the app"

Claude: [Activates Clarity skill]
Before we implement social auth, let me make sure we're aligned:

1. Which providers are we supporting? (Google, GitHub, etc.)
2. Can users link multiple auth methods to one account?
3. What happens to existing email/password users?
...
```

### Explicit Activation

You can explicitly request this skill:

```
You: "I want to add a dashboard feature. Use the requirements griller to help me think through it."

You: "Before we build this, grill me on the requirements."

You: "Act as a principal engineer and help me understand what we need here."
```

## What You'll Get

### Strategic Questions
Claude will ask 4-8 high-impact questions organized into categories:

1. **Business Context**: Why does this matter? What's the goal?
2. **User Experience**: Who uses this? What's the journey?
3. **Technical Constraints**: What are the system boundaries?
4. **Data & State**: What data flows through?
5. **Edge Cases**: What can go wrong?
6. **Trade-offs**: What are alternative approaches?
7. **Testing**: How do we validate success?

### Clear Options
Not just questions - Claude will propose approaches with trade-offs:

```
I see three options:

Option A: Simple integration (2-3 days)
- Pros: Fast, low risk
- Cons: Doesn't handle account linking

Option B: Full featured (1-2 weeks)
- Pros: Handles all scenarios
- Cons: More complex, longer timeline

Which aligns with your priorities?
```

### Risk Flagging
Claude will surface concerns proactively:

```
⚠️ Heads up: If exports can contain 1M+ rows, we should use async
generation + email notification rather than browser download.
Otherwise users will hit timeouts.
```

## Examples

### Example 1: Feature Request

**You**: "Add an export to CSV feature"

**Claude** (with Clarity):
```
Before we build the export feature, let me make sure it handles
real-world usage:

Key Questions:
1. What's the expected data size? (100 rows or 1M rows?)
   This affects whether we need async processing.

2. Should users be able to filter what they export?
   This affects the UI complexity.

3. Any sensitive data in these exports?
   This affects who can export and audit logging needs.

4. Format: Just CSV or also JSON/Excel?
   Each format has different library requirements.

Trade-off:
- Simple: Direct download (works for <10K rows, ships in 1 day)
- Robust: Async job + email (handles any size, needs 2-3 days)

Based on your expected volume, I recommend [X]. Thoughts?
```

### Example 2: Ambiguous Request

**You**: "Improve the search functionality"

**Claude** (with Clarity):
```
Let me understand what "improve" means for search:

1. What specific problems are users facing today?
   (Too slow? Wrong results? Missing features?)

2. What's the expected search volume?
   (Affects whether we need dedicated search infrastructure)

3. Should it handle typos/fuzzy matching?
   (Significantly affects complexity)

4. Any ranking logic needed beyond relevance?
   (Date, popularity, user preferences?)

These answers will determine whether we optimize the current
Postgres full-text search vs move to Elasticsearch.
```

## Question Framework

The skill uses a structured framework inspired by principal engineers at top tech companies:

```
Business Context → User Experience → Technical Constraints →
Data/State → Edge Cases → Trade-offs → Testing Strategy
```

Each question has a purpose:
- Surface hidden complexity
- Validate assumptions
- Explore alternatives
- Align on priorities

## Templates Included

The skill includes templates to structure discussions:

- **Feature Requirements** (`templates/feature-requirements.md`)
  Structured questionnaire for feature discovery

- **Technical Design Questions** (`templates/technical-questions.md`)
  Deep technical considerations checklist

- **MVP Definition** (`templates/mvp-definition.md`)
  Helps narrow scope to shippable minimum

## Communication Style

The Clarity asks questions like a **collaborative senior colleague**, not an interrogator:

❌ **Bad**: "You didn't specify X"
✅ **Good**: "To make sure I build this right, could you clarify X?"

❌ **Bad**: "This won't work"
✅ **Good**: "I want to flag a potential issue - what should happen when...?"

The tone is:
- Respectful (you know your business, Claude knows the tech)
- Helpful (providing context for why questions matter)
- Concise (4-8 great questions, not 20 mediocre ones)

## Skill Philosophy

### Inspired By

This skill embodies how principal engineers and CTOs think:

1. **Understand before building** - Measure twice, cut once
2. **Think holistically** - Consider business, users, and tech together
3. **Surface risks early** - Better to discuss trade-offs upfront
4. **Collaborative decision-making** - Explain options, let users choose
5. **Bias toward shipping** - Questions should clarify, not block progress

### What It's NOT

- ❌ A way to avoid doing work
- ❌ An interrogation that makes users defensive
- ❌ Over-thinking simple tasks
- ❌ Asking theoretical questions that don't affect implementation
- ❌ Questioning well-specified requirements just because

### What It IS

- ✅ A tool to build the right thing right
- ✅ A way to surface unknowns before they become bugs
- ✅ A framework for making better technical decisions
- ✅ A collaborative requirements discovery process

## Integration with Other Skills

Works great with:

- **10x Engineer**: After requirements are clear, implement with 10x principles
- **TDD Master**: Use questions to define test scenarios
- **API Designer**: Questions help design better APIs
- **Security Auditor**: Security questions are part of the framework

## Installation

### Via Claude Code

1. Clone this repository or copy the `requirements-griller` folder
2. Place in your Claude Code skills directory:
   ```bash
   cp -r requirements-griller ~/.claude/skills/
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
- ✅ Be honest about what you don't know
- ✅ Share context about your users/business
- ✅ Think through questions - they're designed to help
- ✅ Push back if a question seems irrelevant (helps improve the skill)

### Don't:
- ❌ Get defensive about questions (they're to help, not judge)
- ❌ Say "I don't know" to everything (share what you do know)
- ❌ Skip this for "quick" features (quick features have hidden complexity)

### Get the Most Value

After Claude asks questions:
1. **Document answers** - Future you will forget
2. **Use decision logs** - Capture why you chose approach X over Y
3. **Share with team** - These discussions surface valuable context
4. **Iterate** - First version doesn't need to solve everything

## Real-World Success Stories

### Before Clarity:
```
User: "Add file upload to the form"
Claude: [Implements basic file upload]
User (later): "Wait, we need to handle 100MB files and virus scanning"
Result: Complete rewrite needed 🚨
```

### After Clarity:
```
User: "Add file upload to the form"
Claude: "Before I implement this, a few key questions:
1. Expected file size? (Affects upload strategy)
2. File types allowed? (Security implications)
3. Virus scanning needed? (Compliance requirement)
..."

User: "Oh good point - yes, we need scanning and 100MB support"
Result: Built right the first time ✅
```

## Contributing

Found this skill helpful? Ways to contribute:

- **Share examples** - Real requirements discussions that went well
- **Improve questions** - Better questions for specific domains
- **Add templates** - Industry-specific requirement gathering
- **Report issues** - Questions that felt off-target or unhelpful

See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

## Resources

- [SKILL.md](SKILL.md) - Full instructions Claude follows
- [Templates](templates/) - Structured requirement gathering tools
- [Examples](examples/) - Real-world question patterns

## License

MIT License - See [LICENSE](../LICENSE) for details

## Feedback

This skill is designed to make you more effective. If questions feel:
- ❌ Too many / overwhelming
- ❌ Not relevant to the task
- ❌ Blocking progress unnecessarily

Please open an issue! The goal is to add value, not friction.

---

**Remember**: The best code is code that solves the right problem. This skill helps ensure you're solving the right problem. 🎯
