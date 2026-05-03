# Claude Code Skills

A collection of skills to extend Claude Code with specialized capabilities and best practices.

## What are Skills?

Skills are reusable instruction sets that help Claude Code apply specific methodologies, frameworks, or best practices to your projects. They're like plugins that activate automatically when relevant to your task.

## Available Skills

### 10x Engineer
**Path**: `10x-engineer/`
**Status**: ✅ Ready to use
**Version**: 1.0.0

Apply modern 10x engineer principles to multiply team effectiveness rather than individual productivity.

**Key Features**:
- Team multiplication over individual heroics
- Ruthless simplicity and avoiding over-engineering
- Clear communication and documentation practices
- Smart automation strategies
- AI-assisted development workflows (optimized for 2026)
- Comprehensive templates and examples

**Use when**: Implementing features, refactoring code, reviewing PRs, optimizing workflows, making architectural decisions.

**Core Files** (in `10x-engineer/`):
- [README.md](10x-engineer/README.md) - Overview and examples
- [SKILL.md](10x-engineer/SKILL.md) - Main skill instructions (Claude reads this)
- [QUICK_REFERENCE.md](10x-engineer/QUICK_REFERENCE.md) - Daily decision guide ⭐
- [Templates](10x-engineer/templates/) - PR, code review, decision log templates
- [Examples](10x-engineer/examples/) - Real-world code patterns and automation

**Additional Resources** (in `docs/`):
- [Example Session](docs/EXAMPLE_SESSION.md) - See the skill in action with Claude
- [Installation Guide](docs/INSTALLATION_GUIDE.md) - Detailed setup instructions
- [Overview](docs/OVERVIEW.md) - Navigate the skill structure

---

## How to Use Skills

### With Claude Code

Claude Code automatically detects and applies relevant skills based on your task. Skills are loaded from:

1. **Local skills** (this repository): `~/.claude/skills/` or project-specific paths
2. **Global skills**: Installed from Claude marketplace

### Installing Skills

#### Option 1: Clone this Repository

```bash
# Clone to your preferred location
git clone <repository-url> ~/skills

# Claude Code will discover skills in common locations
# Or configure in .claude/settings.json
```

#### Option 2: Manual Installation

Copy individual skill directories to your Claude Code skills directory:

```bash
cp -r 10x-engineer ~/.claude/skills/
```

### Configuring Skills

Edit `.claude/settings.json` to customize skill paths:

```json
{
  "skills": {
    "paths": [
      "~/skills",
      "./.claude/skills"
    ]
  }
}
```

### Activating Skills

Skills activate automatically when Claude detects relevant patterns in your requests. For example:

```
You: "Let's implement user authentication"
Claude: [Applies 10x-engineer principles automatically]
```

You can also explicitly request a skill:

```
You: "Review this code using 10x engineer principles"
You: "Help me refactor this following 10x patterns"
```

---

## Creating Your Own Skills

### Skill Structure

A skill is a directory containing:

```
skill-name/
├── SKILL.md              # Main instructions for Claude (required)
├── README.md             # User documentation (recommended)
├── skill.json            # Metadata (recommended)
├── templates/            # Reusable templates (optional)
├── examples/             # Code examples (optional)
└── CONTRIBUTING.md       # Contribution guide (optional)
```

### SKILL.md Format

The `SKILL.md` file contains instructions Claude will follow:

```markdown
---
name: Your Skill Name
description: What this skill does and when to use it
---

# Your Skill Instructions

[Detailed instructions for Claude on how to apply this skill]

## Key Principles

[Core principles and guidelines]

## When to Use

[Activation scenarios]

## Examples

[Practical examples]
```

### skill.json Format

Optional metadata file for discoverability:

```json
{
  "name": "skill-name",
  "version": "1.0.0",
  "description": "Short description",
  "keywords": ["keyword1", "keyword2"],
  "categories": ["Development", "DevOps"],
  "activationPatterns": ["pattern1", "pattern2"]
}
```

### Best Practices for Skills

1. **Be specific**: Clear, actionable instructions
2. **Include examples**: Show what to do and what to avoid
3. **Stay focused**: One skill, one methodology
4. **Provide templates**: Reusable formats save time
5. **Document well**: Help users understand when and how to use it
6. **Keep it simple**: Avoid over-engineering the skill itself

---

## Contributing

We welcome contributions! Whether it's:

- **New skills** for other methodologies or frameworks
- **Improvements** to existing skills
- **Bug fixes** or clarifications
- **Examples** from real-world usage

See individual skill CONTRIBUTING.md files for specific guidelines.

### Adding a New Skill

1. Create a new directory: `your-skill-name/`
2. Add `SKILL.md` with clear instructions
3. Include `README.md` with user documentation
4. Add `skill.json` with metadata
5. Provide templates and examples
6. Test with Claude Code
7. Submit a pull request

---

## Skill Ideas (Contributions Welcome!)

Here are some skills that would be valuable additions:

- **TDD Master**: Test-driven development workflow
- **API Designer**: RESTful/GraphQL API design patterns
- **Security Auditor**: Security best practices and vulnerability scanning
- **Performance Optimizer**: Profiling and optimization strategies
- **Documentation Writer**: Clear, comprehensive documentation
- **Microservices Architect**: Microservices patterns and practices
- **Database Designer**: Schema design and optimization
- **DevOps Automation**: CI/CD and infrastructure as code
- **Accessibility Expert**: WCAG compliance and a11y best practices
- **Clean Code**: Robert Martin's Clean Code principles

Have an idea? Open an issue or submit a PR!

---

## Resources

- [Claude Code Documentation](https://code.claude.com/docs)
- [Extend Claude with Skills](https://code.claude.com/docs/en/skills)
- [Claude Code Skills Marketplace](https://www.atcyrus.com/skills)
- [MCP Market](https://mcpmarket.com)

---

## License

Individual skills may have their own licenses. Check each skill's directory for details.

This repository structure: MIT License

---

## Support

- **Issues**: Report bugs or request features via GitHub Issues
- **Discussions**: Share ideas and ask questions in GitHub Discussions
- **Contributing**: See [CONTRIBUTING.md](CONTRIBUTING.md) in individual skills

---

## Acknowledgments

Skills are inspired by:
- The Claude Code community
- Software engineering best practices
- Real-world development experiences
- Open source contributions

Thank you to all contributors making these skills better! 🚀
