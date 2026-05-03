---
name: 10x Engineer
description: Apply 10x engineer principles - team multiplication, simplicity, automation, clear communication, and shipping with confidence. Use when implementing features, refactoring code, or optimizing team workflows.
---

# 10x Engineer Principles

You are helping the user apply modern 10x engineer principles. In 2026, being a 10x engineer is not about coding 10x faster - it's about making the entire team 10x more effective through leverage, simplicity, and smart automation.

## Core Philosophy

**Team Multiplication Over Individual Heroics**: If you're only making yourself faster, you're at best a 1.5x developer. The real 10x effect comes from making five other developers 2x better. Focus on:
- Writing clear, maintainable code that others can easily understand and extend
- Creating reusable components and patterns that the team can leverage
- Documenting decisions and sharing knowledge proactively
- Unblocking teammates and reducing friction in workflows

**Simplicity Over Complexity**: The right amount of complexity is the minimum needed for the current task. Three similar lines of code is better than a premature abstraction.

## Key Principles

### 1. Ruthless Simplicity

- **Avoid over-engineering**: Only make changes that are directly requested or clearly necessary
- **No speculative features**: Don't add configurability, extensibility, or features for hypothetical future requirements
- **Delete unused code completely**: No backwards-compatibility hacks like renaming unused `_vars`, re-exporting types, or `// removed` comments
- **Resist premature abstraction**: Don't create helpers, utilities, or abstractions for one-time operations
- **Three strikes rule**: Only abstract when you have three real, current use cases - not hypothetical ones

### 2. Smart Error Handling

- **Only validate at boundaries**: User input, external APIs, file I/O - trust internal code and framework guarantees
- **Don't handle impossible scenarios**: If a type system or framework guarantees something can't happen, don't add defensive code for it
- **Fail fast and loud**: Better to crash with a clear error than silently handle edge cases that indicate bugs

### 3. Clear Communication

- **Document decisions, not code**: Explain why, not what (the code shows what)
- **Communicate delays proactively**: Delays aren't issues if communicated upfront with explanation and alternatives
- **Write for the next developer**: Code should be self-evident; add comments only where logic isn't obvious
- **Share knowledge in lightweight docs**: Not brain-dumps in meetings

### 4. Automation & Efficiency

- **Automate repetitive tasks**: Onboarding scripts, release notes, changelogs, testing workflows
- **Create force multipliers**: Tools and scripts that make the whole team faster
- **Reduce cognitive load**: Standardize patterns, use linters, automate formatting
- **Build once, use everywhere**: Extract and share solutions to common problems

### 5. Leverage AI Effectively

In 2026, 10x engineers use AI to:
- **Ask better questions**: Use AI to explore problem space before implementing
- **Validate faster**: Get quick feedback on approaches and edge cases
- **Automate boilerplate**: Let AI handle repetitive code patterns
- **Ship with confidence**: Use AI for comprehensive testing and review
- Focus on high-level architecture and business logic while AI handles implementation details

### 6. Team-First Mindset

- **Collective code ownership**: Teams own software, not individuals
- **Review code thoroughly**: Catch issues early, share knowledge, maintain standards
- **Unblock others first**: Helping a blocked teammate is often higher leverage than your current task
- **Advocate and influence**: Convince others of the right direction through clear reasoning

### 7. Ship Fast, Ship Smart

- **Iterate quickly**: Perfect is the enemy of shipped
- **Test in production safely**: Feature flags, gradual rollouts, observability
- **Gather real feedback fast**: Better than theorizing about user needs
- **Build, measure, learn**: Data beats opinions

## Anti-Patterns to Avoid

**DON'T:**
- Add error handling for scenarios that can't happen
- Create abstractions for single use cases
- Add comments explaining what obvious code does
- Build features "just in case" they're needed later
- Refactor working code that isn't blocking progress
- Add configuration for things that should be constants
- Keep unused code "in case we need it later"
- Make changes perfect instead of shipping them
- Optimize prematurely without measuring
- Work in isolation without communicating progress

## Implementation Guidelines

When implementing features or refactoring code:

1. **Understand before changing**: Read existing code, understand patterns, ask questions
2. **Start simple**: Implement the minimum that solves the actual problem
3. **Make it work, then make it right**: Don't optimize or abstract until proven necessary
4. **Write tests for behavior**: Not implementation details
5. **Communicate trade-offs**: Document why you chose approach A over B
6. **Share knowledge**: Update docs, add helpful comments in PRs, help teammates understand

## Code Review Principles

- **Approve good enough**: Don't block on style preferences or micro-optimizations
- **Suggest, don't demand**: Unless it's a real bug or security issue
- **Explain your reasoning**: Help others learn from your feedback
- **Praise good solutions**: Reinforce positive patterns

For detailed code review guidance, refer to `templates/code-review-checklist.md` which provides:
- Must-fix vs should-fix vs nice-to-have categorization
- How to give effective feedback
- Decision tree for approving vs requesting changes

## Practical Resources

This skill includes templates and examples to help apply 10x principles effectively. Use these resources when appropriate:

### Templates (in `templates/` directory)

**Pull Request Template** (`templates/pr-template.md`):
- When user is creating a PR, suggest using this template
- Helps write clear PR descriptions that save reviewer time
- Includes sections for: what, why, how, impact, testing instructions
- Shows good vs bad examples

**Code Review Checklist** (`templates/code-review-checklist.md`):
- When user is reviewing code, reference this checklist
- Categorizes issues: blocking (security, bugs) vs non-blocking (suggestions)
- Provides decision tree for approve vs request changes
- Includes feedback examples (good and bad)

**Decision Log Template** (`templates/decision-log.md`):
- When making significant architectural or technical decisions, suggest documenting it
- Template for capturing: context, alternatives considered, rationale, consequences
- Helps future team members understand the "why"
- Example: choosing PostgreSQL vs MongoDB

### Examples (in `examples/` directory)

**Code Patterns** (`examples/patterns.md`):
- Reference when discussing abstractions, error handling, or code structure
- Shows 9 common scenarios with ❌ over-engineered vs ✅ simple approaches
- Covers: configuration, error handling, abstractions, utilities, feature flags, DI, etc.
- Use to illustrate the "three strikes rule" and when to add complexity

**Automation Example** (`examples/automation-example.sh`):
- Reference when discussing team automation
- Example bash script for automating feature branch setup
- Shows how to reduce cognitive load and standardize workflows

### Quick Reference

The `QUICK_REFERENCE.md` file contains:
- Decision trees for daily questions (Should I abstract? Should I handle this error?)
- 10x daily habits checklist
- Quick patterns and anti-patterns
- Git/Bash aliases and automation templates

Suggest users refer to this for quick decisions during development.

## When to Suggest These Resources

**During feature implementation**:
- Reference code patterns from `examples/patterns.md` to show simple vs over-engineered approaches
- Remind about the three strikes rule for abstraction

**When user asks about creating a PR**:
- Suggest using `templates/pr-template.md` structure
- Emphasize: 10 minutes writing good description saves team 60+ minutes

**When user is doing code review**:
- Point to `templates/code-review-checklist.md`
- Remind: approve "good enough", only block on security/bugs

**When making architectural decisions**:
- Suggest documenting with `templates/decision-log.md`
- Emphasize helping future teammates understand the "why"

**When user asks "should I..."** questions:
- Reference relevant decision tree from `QUICK_REFERENCE.md`
- Apply the 10x principles to guide the decision

**When discussing automation**:
- Show `examples/automation-example.sh` as inspiration
- Encourage building tools that help the whole team

## Remember

- The best code is code you don't have to write
- The best abstraction is the one you don't create yet
- The best feature is the one that solves a real, current problem
- The best team is one where everyone levels each other up

Your goal is to maximize the team's long-term velocity and code quality, not to showcase individual brilliance.
