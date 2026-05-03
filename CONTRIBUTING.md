# Contributing to Claude Code Skills

Thank you for your interest in contributing to the Skills repository! This guide will help you contribute new skills or improve existing ones.

## Types of Contributions

### 1. New Skills
Create a new skill for a methodology, framework, or best practice you find valuable.

### 2. Improve Existing Skills
- Fix typos or unclear sections
- Add examples or templates
- Update for new best practices
- Add missing edge cases

### 3. Documentation
- Improve installation guides
- Add usage examples
- Create tutorials

## Quick Start

### Adding a New Skill

1. **Plan your skill**
   - What problem does it solve?
   - Who will use it?
   - What makes it different from existing skills?

2. **Create skill directory**
   ```bash
   mkdir your-skill-name
   cd your-skill-name
   ```

3. **Required files**
   - `SKILL.md` - Instructions for Claude (REQUIRED)
   - `README.md` - User documentation (RECOMMENDED)
   - `skill.json` - Metadata (RECOMMENDED)

4. **Optional but valuable**
   - `templates/` - Reusable templates
   - `examples/` - Code examples
   - `QUICK_REFERENCE.md` - Daily cheat sheet
   - `CHANGELOG.md` - Version history

5. **Test your skill**
   - Use it with Claude Code
   - Verify instructions are clear
   - Ensure examples work

6. **Submit PR**
   - Update main README.md to list your skill
   - Provide clear description
   - Include usage examples

### Improving Existing Skills

1. Fork the repository
2. Make your changes
3. Test with Claude Code
4. Submit PR with clear description
5. Reference any issues you're addressing

## Skill Structure

### Minimal Skill

```
skill-name/
├── SKILL.md              # Instructions for Claude
├── README.md             # User documentation
└── skill.json            # Metadata
```

### Complete Skill

```
skill-name/
├── SKILL.md              # Instructions for Claude
├── README.md             # User documentation
├── QUICK_REFERENCE.md    # Daily cheat sheet
├── skill.json            # Metadata
├── CHANGELOG.md          # Version history
├── templates/            # Reusable templates
│   └── *.md
└── examples/             # Code examples
    └── *
```

## SKILL.md Format

This is what Claude reads. Make it clear and actionable:

```markdown
---
name: Skill Name
description: What it does and when to use it
---

# Skill Instructions

[Detailed instructions for Claude]

## Core Principles

[Key principles to follow]

## When to Use

[Scenarios that trigger this skill]

## Practical Resources

[Reference templates/ and examples/ if you have them]

## Examples

[Concrete examples]
```

## skill.json Format

Helps with discoverability:

```json
{
  "name": "skill-name",
  "version": "1.0.0",
  "description": "Brief description",
  "keywords": ["keyword1", "keyword2"],
  "categories": ["Development"],
  "activationPatterns": ["pattern1", "pattern2"]
}
```

## Guidelines

### Writing Style

**Be concise**: Developers are busy
```markdown
❌ "In contemporary software development..."
✅ "Keep code simple"
```

**Be practical**: Show, don't just tell
```markdown
❌ "Consider using appropriate patterns"
✅ [code example showing the pattern]
```

**Be opinionated**: Skills should have a clear point of view
```markdown
✅ "Don't abstract until you have 3 use cases"
Not: "Consider abstracting when appropriate"
```

### Code Examples

- Use TypeScript/JavaScript when possible (most accessible)
- Show both ✅ good and ❌ bad examples
- Keep examples realistic (no foo/bar)
- Include comments explaining the principle

### Templates

- Explain when to use them (and when not to)
- Provide filled examples
- Keep them simple and focused
- Include usage tips

## What Makes a Good Skill?

### Clear Value
- Solves a specific, real problem
- Used repeatedly, not one-off
- Provides actionable guidance

### Well-Structured
- SKILL.md is clear and organized
- Examples are concrete and helpful
- Templates are practical and reusable

### Tested
- You've used it yourself
- Instructions work as expected
- Examples are accurate

### Documented
- README explains what it does
- Installation/usage is clear
- Examples show it in action

## Review Process

### What We Look For

✅ **Clear value**: Does this help developers?
✅ **Practical**: Can someone use this today?
✅ **Well-explained**: Is the reasoning clear?
✅ **Tested**: Does it work?
✅ **Organized**: Easy to navigate?

### Common Feedback

💭 **Needs examples**: Abstract principles need concrete code
💭 **Too complex**: Can this be simpler?
💭 **Unclear activation**: When should this skill be used?
💭 **Missing documentation**: Need README or better SKILL.md

## Commit Guidelines

Keep commits focused:

```bash
✅ Add TDD skill with templates and examples
✅ Fix typo in 10x engineer error handling section
✅ Update PR template with testing checklist

❌ Updates
❌ More stuff
❌ WIP
```

## Code of Conduct

### Be Respectful
- Critique ideas, not people
- Assume good intentions
- Focus on constructive feedback

### Be Collaborative
- Help others contribute
- Share what you learned
- Welcome different perspectives

### Be Professional
- Keep discussions technical
- Support the community
- Foster inclusive environment

## Skill Ideas

Here are some skills we'd love to see:

- **TDD Master**: Test-driven development workflow
- **API Designer**: RESTful/GraphQL API patterns
- **Security Auditor**: Security best practices
- **Performance Optimizer**: Profiling and optimization
- **Documentation Writer**: Clear, comprehensive docs
- **Microservices Architect**: Microservices patterns
- **Database Designer**: Schema design and optimization
- **DevOps Automation**: CI/CD and infrastructure as code
- **Accessibility Expert**: WCAG compliance and a11y
- **Clean Code**: Robert Martin's Clean Code principles

Have another idea? Great! Open an issue to discuss.

## Questions?

- **Not sure if your idea fits?** Open an issue
- **Found a mistake?** Submit a PR
- **Need help?** Open a discussion

## License

By contributing, you agree that your contributions will be licensed under the MIT License (or the license specified in the skill directory).

## Recognition

Contributors will be:
- Listed in CHANGELOG.md for their contributions
- Appreciated by developers using skills daily
- Part of making development teams more effective

---

Thank you for contributing! Every skill makes development better for everyone. 🚀
