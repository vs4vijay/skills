# Contributing to Clarity

Thank you for your interest in improving the Clarity skill! This document explains how to contribute.

---

## What We're Looking For

### 1. Improved Question Patterns
- Better ways to frame requirements questions
- Domain-specific question frameworks (e.g., ML/AI features, mobile apps, APIs)
- Questions that reveal hidden complexity
- Questions that prevent common production issues

### 2. Real-World Examples
- Actual requirements conversations that went well
- Cases where asking the right question prevented issues
- Examples from different domains (fintech, healthcare, e-commerce, etc.)
- Both good and bad examples (what works and what doesn't)

### 3. Templates & Checklists
- Industry-specific requirement templates (e.g., healthcare compliance, financial services)
- Checklists for specific feature types (auth, payments, real-time, ML)
- Decision frameworks for common trade-offs

### 4. Documentation Improvements
- Clarifications where the skill is confusing
- Better explanations of when to use specific patterns
- More examples of effective vs ineffective questions

---

## How to Contribute

### Reporting Issues

If the skill asks questions that:
- ❌ Feel too numerous or overwhelming
- ❌ Aren't relevant to the task at hand
- ❌ Block progress unnecessarily
- ❌ Don't add value

**Please open an issue** with:
1. What you asked Claude to do
2. What questions Claude asked
3. Why the questions weren't helpful
4. What would have been more useful

### Suggesting Improvements

**Open an issue** or **pull request** with:
1. What you're improving (be specific)
2. Why it's better than the current version
3. Examples of when to use it
4. Any trade-offs or considerations

### Adding New Content

#### Adding Question Patterns

Create or update files in `examples/` with:

```markdown
## Pattern Name

### Scenario
[Describe when this pattern applies]

### Example Questions
[Show the actual questions to ask]

### Why This Works
[Explain the reasoning]

### Common Mistakes
[What to avoid]
```

#### Adding Templates

Add new templates to `templates/` with:
- Clear structure (headings, sections)
- Examples of good answers
- Guidance on when to use
- Both detailed and quick-reference versions

#### Improving SKILL.md

When updating the core skill instructions (`SKILL.md`):
1. **Test thoroughly** - Try it with multiple feature scenarios
2. **Keep it concise** - Claude's context matters
3. **Provide examples** - Show, don't just tell
4. **Maintain structure** - Follow existing section format
5. **Explain reasoning** - Help Claude understand WHY, not just WHAT

---

## Contribution Guidelines

### Style Guide

**Questions should be**:
- ✅ Specific and actionable
- ✅ Focused on what changes the implementation
- ✅ Collaborative, not interrogative
- ✅ Grouped by category (UX, data, integration, etc.)
- ✅ 4-8 questions max per feature (not 20+)

**Avoid**:
- ❌ Obvious questions (things easily found in code)
- ❌ Theoretical questions (aliens attacking the server)
- ❌ Judgmental phrasing ("Why would you do that?")
- ❌ Question walls (overwhelming users)

### Code of Conduct

- Be respectful and collaborative
- Focus on making the skill more helpful
- Assume good intent from others
- Provide constructive feedback
- Welcome newcomers

### Testing Your Changes

Before submitting:

1. **Test with multiple scenarios**
   - Simple feature request
   - Ambiguous request
   - Complex feature
   - Well-specified feature

2. **Check that questions**:
   - Uncover real complexity
   - Are concise (not overwhelming)
   - Lead to better implementations
   - Feel collaborative, not blocking

3. **Verify tone**:
   - Helpful, not judgmental
   - Respectful of user's expertise
   - Explains WHY questions matter
   - Proposes solutions, not just questions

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
(new patterns, major restructuring)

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

**Example 1: Domain-Specific Pattern**
```
Added: Security feature requirements pattern

Includes questions for:
- Authentication & authorization
- Data encryption
- Audit logging
- Compliance requirements (SOC2, GDPR, HIPAA)

Tested with: OAuth implementation, PII handling, payment processing
```

**Example 2: Improved Question Framework**
```
Updated: Performance questions section

Changes:
- Added scale-specific thresholds (10 users, 1000, 10K, 100K+)
- Included infrastructure recommendations per scale
- Added cost considerations
- Simplified from 12 questions to 6 high-impact ones

Why better: More actionable, clearer trade-offs, less overwhelming
```

**Example 3: Real-World Example**
```
Added: Real-time feature example

Shows actual conversation where questions revealed:
- "Real-time" meant 30-second updates (not sub-second)
- 50 concurrent users (not 10K)
- Led to polling approach instead of WebSockets
- Saved 2 weeks of over-engineering

Demonstrates: Clarifying ambiguous terms, scaling to actual needs
```

### ❌ Less Helpful Contributions

**Example 1: Too Theoretical**
```
Added 50 questions about space-time continuum edge cases
```
**Why**: Not practical, won't happen in real projects

**Example 2: Too Generic**
```
Added question: "Have you thought about this feature?"
```
**Why**: Vague, doesn't guide toward better implementation

**Example 3: Adds Complexity**
```
Added 30 new questions to every feature conversation
```
**Why**: Overwhelming, defeats purpose of focused questions

---

## Areas We Need Help

### High Priority

1. **Domain-Specific Patterns**
   - Healthcare/medical features
   - Financial/payment features
   - ML/AI features
   - Mobile app features
   - API design features

2. **Question Frameworks for**:
   - Microservices architecture
   - Event-driven systems
   - Real-time/streaming features
   - Data pipelines
   - Infrastructure as code

3. **Industry Compliance**:
   - GDPR requirements checklist
   - HIPAA compliance questions
   - PCI-DSS for payments
   - SOC2 considerations

### Medium Priority

4. **Better Examples**:
   - More before/after comparisons
   - Real production incidents prevented by questions
   - Diverse tech stacks (not just web apps)

5. **Improved Templates**:
   - Quick-reference checklists (1-page)
   - Decision trees for common trade-offs
   - MVP scoping worksheets

### Lower Priority

6. **Documentation**:
   - Video walkthrough of using the skill
   - Blog post with real examples
   - Integration with other skills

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

Every contribution makes this skill more helpful for developers building software. Whether you're fixing a typo or adding a major pattern, your help is appreciated! 🙏
