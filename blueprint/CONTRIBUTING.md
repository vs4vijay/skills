# Contributing to Blueprint

Thank you for your interest in improving the Blueprint skill! This document explains how to contribute.

---

## What We're Looking For

### 1. Improved Templates
- Better design document structures
- Domain-specific templates (microservices, ML/AI, mobile apps, APIs)
- Quick-reference checklists
- Templates for specific use cases (migration, refactoring, new systems)

### 2. Real-World Examples
- Actual design documents from projects
- Before/after examples showing impact
- Examples from different domains (fintech, healthcare, e-commerce, SaaS)
- Common pitfalls and how to avoid them

### 3. Architectural Patterns
- Design patterns for common problems
- Scaling strategies (horizontal, vertical, sharding)
- Integration patterns (REST, GraphQL, event-driven)
- Data modeling patterns
- Deployment strategies (blue-green, canary, rolling)

### 4. Documentation Improvements
- Clarifications where the skill is confusing
- Better explanations of when to use specific sections
- More examples of diagrams and schemas
- Tips for creating effective design docs

---

## How to Contribute

### Reporting Issues

If the skill creates design docs that:
- ❌ Are too lengthy or overwhelming
- ❌ Miss critical sections
- ❌ Don't apply to your use case
- ❌ Are too generic or not actionable

**Please open an issue** with:
1. What you asked Claude to design
2. What design doc Claude created
3. What was missing or unhelpful
4. What would have been more useful

### Suggesting Improvements

**Open an issue** or **pull request** with:
1. What you're improving (be specific)
2. Why it's better than the current version
3. Examples of when to use it
4. Any trade-offs or considerations

### Adding New Content

#### Adding Templates

Create new templates in `templates/` with:

```markdown
# [Template Name]

**Purpose**: [When to use this template]

**Best For**: [Type of project or feature]

## Section 1: [Name]
[Content and guidance]

## Section 2: [Name]
[Content and guidance]

---

**Usage Tips**:
- [Tip 1]
- [Tip 2]
```

#### Adding Examples

Add new examples to `examples/` with:

```markdown
## Example: [Feature/System Name]

### Scenario
[Describe what the user wants to build]

### Design Document
[Show the actual design doc created]

### Key Takeaways
[What makes this design good? What patterns are used?]
```

#### Improving SKILL.md

When updating the core skill instructions (`SKILL.md`):
1. **Test thoroughly** - Try it with multiple design scenarios
2. **Keep it concise** - Claude's context matters
3. **Provide examples** - Show, don't just tell
4. **Maintain structure** - Follow existing section format
5. **Explain reasoning** - Help Claude understand WHY, not just WHAT

---

## Contribution Guidelines

### Style Guide

**Design docs should be**:
- ✅ Clear and structured (headings, tables, diagrams)
- ✅ Actionable (not just facts, but guidance)
- ✅ Specific (actual schemas, endpoints, error codes)
- ✅ Realistic (acknowledge trade-offs and limitations)
- ✅ Visual (ASCII diagrams for architecture)

**Avoid**:
- ❌ Generic boilerplate (customize for the feature)
- ❌ Over-engineering (design for current needs, plan for future)
- ❌ Missing critical sections (security for payment systems)
- ❌ Lengthy docs nobody will read (concise but comprehensive)

### Code of Conduct

- Be respectful and collaborative
- Focus on making the skill more helpful
- Assume good intent from others
- Provide constructive feedback
- Welcome newcomers

### Testing Your Changes

Before submitting:

1. **Test with multiple scenarios**
   - Simple CRUD API
   - Complex distributed system
   - Data pipeline
   - Authentication system

2. **Check that design docs**:
   - Cover all relevant sections
   - Are concise but comprehensive
   - Include diagrams and examples
   - Document trade-offs and decisions

3. **Verify quality**:
   - Clear and easy to follow
   - Actionable (engineers can implement from this)
   - Realistic (acknowledges constraints)

---

## Contribution Process

### For Small Changes
(typos, clarifications, small improvements)

1. Fork the repository
2. Make your changes
3. Submit a pull request with:
   - Clear description of what changed
   - Why the change improves the skill

### For Large Changes
(new templates, major restructuring)

1. **Open an issue first** to discuss
2. Get feedback on the approach
3. Implement the changes
4. Submit PR with:
   - Link to the issue
   - Examples of the improvement in action
   - Any testing you did

---

## What Makes a Good Contribution?

### ✅ Great Contributions

**Example 1: Domain-Specific Template**
```
Added: Microservices design template

Includes sections for:
- Service boundaries and responsibilities
- Inter-service communication (sync vs async)
- Data ownership and consistency
- Service discovery and load balancing
- Distributed tracing and monitoring

Tested with: Payment service, Order service, Notification service
```

**Example 2: Improved Section**
```
Updated: Database Schema section

Changes:
- Added partitioning strategy examples
- Included migration strategy templates
- Added index optimization guidance
- Simplified from 20 sub-sections to 8 high-impact ones

Why better: More actionable, clearer examples, less overwhelming
```

**Example 3: Real-World Example**
```
Added: Authentication system example

Shows actual design for:
- Multi-provider OAuth (Google, GitHub, Email)
- Account linking strategy
- Token management (JWT, refresh tokens)
- Security considerations (PKCE, CSRF prevention)

Demonstrates: Security-first design, clear API contracts, comprehensive error handling
```

### ❌ Less Helpful Contributions

**Example 1: Too Generic**
```
Added: Generic "do everything" template
```
**Why**: Not tailored to specific use cases, too broad to be useful

**Example 2: Over-Engineered**
```
Added: Blockchain-based design for simple CRUD API
```
**Why**: Over-engineering for the problem, not practical

**Example 3: Adds Complexity**
```
Added 50 more sections to design doc template
```
**Why**: Makes docs overwhelming, defeats purpose of clear design

---

## Areas We Need Help

### High Priority

1. **Domain-Specific Templates**
   - Microservices architecture
   - Event-driven systems
   - ML/AI systems
   - Mobile app backends
   - Real-time systems

2. **Architectural Patterns**:
   - API gateway patterns
   - Database sharding strategies
   - Caching strategies
   - Message queue patterns
   - CQRS and Event Sourcing

3. **Security Patterns**:
   - Zero-trust architecture
   - Multi-tenancy isolation
   - Secrets management
   - Compliance frameworks (GDPR, HIPAA, PCI-DSS)

### Medium Priority

4. **Better Examples**:
   - More real-world design docs
   - Before/after comparisons
   - Failed designs and lessons learned
   - Diverse tech stacks

5. **Improved Templates**:
   - Migration strategy template
   - Cost optimization template
   - Architecture decision records (ADRs)
   - Capacity planning template

### Lower Priority

6. **Documentation**:
   - Video walkthrough of using the skill
   - Blog post with real examples
   - Integration with other skills (Clarity, 10x Engineer)

---

## Recognition

Contributors will be:
- Listed in the skill's README
- Credited in the CHANGELOG
- Thanked in release notes

Significant contributions may lead to co-maintainer status.

---

## Questions?

- **Issues**: Open a GitHub issue
- **Discussions**: Use GitHub Discussions for ideas/questions
- **Email**: [If you have a private way to reach maintainers]

---

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

## Thank You!

Every contribution makes this skill more helpful for engineers building systems. Whether you're fixing a typo or adding a major template, your help is appreciated! 🙏
