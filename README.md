# Claude Code Skills

A collection of skills to extend Claude Code with specialized capabilities and best practices.

## What are Skills?

Skills are reusable instruction sets that help Claude Code apply specific methodologies, frameworks, or best practices to your projects. They're like plugins that activate automatically when relevant to your task.

## 📊 Collection Overview

**6 Professional Skills** covering the complete development lifecycle:

| Skill | Purpose | Lines | Activation |
|-------|---------|-------|------------|
| **Clarity** | Requirements gathering | 5.8K | "add feature", "clarity", "requirements" |
| **Blueprint** | Technical design docs | 5.9K | "design doc", "blueprint", "architecture" |
| **Snapshot** | Test scenario design | 5.3K | "test cases", "test plan", "what to test" |
| **10x Engineer** | Implementation | 4.5K | "implement", "refactor", "code review" |
| **Safeguard** | Security audit | 4.3K | "security review", "audit", "vulnerabilities" |
| **Pathfinder** | Codebase exploration | 7.2K | "explore codebase", "how does this work" |

**Total**: ~33,000 lines of professional guidance, templates, and examples

---

## 🎯 Visual Workflow

```
┌─────────────────────────────────────────────────────────────┐
│                   DEVELOPMENT LIFECYCLE                      │
└─────────────────────────────────────────────────────────────┘

    ┌───────────┐
    │  Clarity  │  "What are we building and why?"
    │Requirements│  Asks strategic questions
    └─────┬─────┘  Surfaces hidden complexity
          │
          ▼
    ┌───────────┐
    │ Blueprint │  "How should we build it?"
    │   Design  │  Creates technical design docs
    └─────┬─────┘  Architecture, APIs, database
          │
          ▼
    ┌───────────┐
    │ Snapshot  │  "How do we test it?"
    │  Testing  │  Generates test scenarios
    └─────┬─────┘  Happy path, edge cases, E2E
          │
          ▼
    ┌───────────┐
    │10x Enginee│  "Let's build it right"
    │    Code   │  Implements with best practices
    └─────┬─────┘  Clean, maintainable, documented
          │
          ▼
    ┌───────────┐
    │ Safeguard │  "Is it secure?"
    │  Security │  Audits for vulnerabilities
    └─────┬─────┘  OWASP, compliance, threats
          │
          ▼
    ┌───────────┐
    │   SHIP    │  Deploy with confidence
    └───────────┘

    ┌───────────┐
    │Pathfinder │  (Use anytime)
    │  Explore  │  "How does this codebase work?"
    └───────────┘  Maps architecture, traces flows
```

## Available Skills

### Complete Development Workflow

These skills work together to cover the entire development lifecycle:

```
1. Clarity      → Ask strategic questions about requirements
2. Blueprint    → Create technical design documents
3. Snapshot     → Design comprehensive test scenarios
4. 10x Engineer → Implement with best practices
5. Safeguard    → Security and compliance review
6. Pathfinder   → Explore and understand codebases (anytime)
```

### Quick Decision Matrix

| Your Situation | Use This Skill | Result |
|----------------|----------------|--------|
| "Add feature X" (vague request) | **Clarity** | 4-8 strategic questions surface hidden complexity |
| Need architecture doc for feature | **Blueprint** | Complete technical design with diagrams |
| Don't know what to test | **Snapshot** | Comprehensive test plan with priorities |
| Ready to write code | **10x Engineer** | Clean, maintainable implementation |
| Before deploying to production | **Safeguard** | Security audit with severity levels |
| "How does this code work?" | **Pathfinder** | Architecture map and data flow diagram |
| Exploring unfamiliar codebase | **Pathfinder** | Onboarding guide with visual maps |
| Critical feature (auth, payments) | **All 5** | Complete workflow for high-risk features |

---

### 1. Clarity
**Path**: `clarity/`
**Status**: ✅ Ready to use
**Version**: 1.0.0

Bring clarity to feature requirements through strategic questioning. Acts as a principal engineer/CTO who asks insightful questions before implementation.

**Key Features**:
- 7-category questioning framework (Business, UX, Technical, Data, Edge Cases, Trade-offs, Testing)
- 4-8 high-impact questions (not overwhelming)
- Collaborative tone, not interrogative
- Surfaces hidden complexity early
- Prevents "we should have asked that earlier" moments

**Use when**: New feature requests, ambiguous requirements, architectural decisions, critical features (auth, payments, data).

**Activates on**: "add feature", "implement", "clarity", "clarify", "requirements", "think it through", "principal engineer"

**Core Files**:
- [README.md](clarity/README.md) - Overview and examples
- [SKILL.md](clarity/SKILL.md) - Core questioning framework
- [Templates](clarity/templates/) - Feature requirements, technical questions, MVP definition
- [Examples](clarity/examples/) - Real-world question patterns

---

### 2. Blueprint
**Path**: `blueprint/`
**Status**: ✅ Ready to use
**Version**: 1.0.0

Technical design document generator. Creates comprehensive architecture docs after requirements are clear.

**Key Features**:
- 11 design sections (architecture, API, database, security, performance, deployment, monitoring, testing)
- ASCII diagrams for visual communication
- API contracts and database schemas
- Rollout strategies with feature flags
- Risk identification and open questions

**Use when**: After requirements gathering (Clarity), before implementation, for architectural decisions.

**Activates on**: "blueprint", "design doc", "technical design", "architecture doc", "create design", "plan the architecture"

**Core Files**:
- [README.md](blueprint/README.md) - Overview and examples
- [SKILL.md](blueprint/SKILL.md) - Design framework
- [Templates](blueprint/templates/) - Technical design doc, API contract, database schema, rollout strategy
- [Examples](blueprint/examples/) - 5 real-world design docs (REST API, real-time system, file upload, auth, data pipeline)

---

### 3. Snapshot
**Path**: `snapshot/`
**Status**: ✅ Ready to use
**Version**: 1.0.0

Test scenario designer. Generates comprehensive test cases from requirements ensuring thorough coverage.

**Key Features**:
- 10 test categories (Happy path, edge cases, errors, integration, performance, security, accessibility, E2E)
- BDD format (Given/When/Then)
- Test pyramid guidance (70% unit, 20% integration, 10% E2E)
- Risk-based prioritization (P0-P3)
- Test data generation patterns

**Use when**: After requirements are gathered, before or during implementation, for QA planning.

**Activates on**: "snapshot", "test cases", "test scenarios", "test plan", "what to test", "test strategy", "qa"

**Core Files**:
- [README.md](snapshot/README.md) - Overview and examples
- [SKILL.md](snapshot/SKILL.md) - Test design framework
- [Templates](snapshot/templates/) - Test plan, test cases, test data, E2E scenarios
- [Examples](snapshot/examples/) - Authentication, search, file upload, payments, API testing

---

### 4. 10x Engineer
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

### 5. Safeguard
**Path**: `safeguard/`
**Status**: ✅ Ready to use
**Version**: 1.0.0

Security and compliance auditor. Proactively reviews code for vulnerabilities and compliance issues before shipping.

**Key Features**:
- OWASP Top 10 (2021) comprehensive review
- Authentication, authorization, data protection audits
- Compliance frameworks (GDPR, HIPAA, PCI-DSS, SOC 2)
- STRIDE threat modeling
- Severity-based reporting (Critical, High, Medium, Low)
- Specific remediation steps with code examples

**Use when**: Before merging PRs, before production deployment, for auth/payments/PII features, security reviews.

**Activates on**: "safeguard", "security review", "audit", "check security", "vulnerabilities", "compliance check"

**Core Files**:
- [README.md](safeguard/README.md) - Overview and examples
- [SKILL.md](safeguard/SKILL.md) - Security audit framework
- [Templates](safeguard/templates/) - Security checklist, OWASP Top 10 review, compliance checklists, threat model
- [Examples](safeguard/examples/) - SQL injection, XSS, broken access control, exposed secrets, GDPR violations

---

### 6. Pathfinder
**Path**: `pathfinder/`
**Status**: ✅ Ready to use
**Version**: 1.0.0

Codebase explorer and onboarding guide. Helps developers understand unfamiliar codebases through systematic exploration.

**Key Features**:
- 10-step exploration framework (overview → entry points → patterns → data flow → components)
- ASCII diagrams and visual maps
- Architecture documentation generation
- Data flow tracing (request → response)
- Onboarding guides for new developers
- Progressive complexity building

**Use when**: Exploring unfamiliar code, onboarding to new projects, understanding legacy systems, debugging complex issues.

**Activates on**: "pathfinder", "explore codebase", "how does this work", "architecture overview", "trace flow", "onboarding"

**Core Files**:
- [README.md](pathfinder/README.md) - Overview and examples
- [SKILL.md](pathfinder/SKILL.md) - Exploration framework
- [Templates](pathfinder/templates/) - Codebase map, architecture overview, data flow diagram, onboarding guide
- [Examples](pathfinder/examples/) - Express API, React+Redux, Django, microservices, legacy PHP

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

## Example Workflow

Here's how the skills work together in practice:

### Feature Development Flow

```bash
# Step 1: Understand requirements
You: "Add user authentication to the app"
Claude: [Activates Clarity]
        Asks strategic questions about providers, account linking,
        existing users, security requirements

# Step 2: Design the solution
You: "Create a technical design doc"
Claude: [Activates Blueprint]
        Generates architecture doc with API contracts, database schema,
        security considerations, rollout strategy

# Step 3: Plan testing
You: "What should we test?"
Claude: [Activates Snapshot]
        Creates comprehensive test plan with happy path, edge cases,
        security tests, integration tests

# Step 4: Implement
You: "Let's build it"
Claude: [Activates 10x Engineer]
        Implements with best practices, clear code, documentation

# Step 5: Security review
You: "Security review before we ship"
Claude: [Activates Safeguard]
        Audits for OWASP Top 10, auth vulnerabilities, compliance issues

# Step 6: Explore existing code (anytime)
You: "How does the current auth system work?"
Claude: [Activates Pathfinder]
        Maps architecture, traces data flow, explains patterns
```

### Benefits of This Workflow

- **Clarity** prevents building the wrong thing (saves days of rework)
- **Blueprint** aligns on architecture before coding (prevents refactors)
- **Snapshot** ensures comprehensive testing (catches bugs early)
- **10x Engineer** delivers clean, maintainable code (reduces tech debt)
- **Safeguard** catches security issues before production (prevents breaches)
- **Pathfinder** speeds up understanding (hours → minutes)

**Total time investment**: ~30-60 minutes upfront planning
**Time saved**: Days to weeks of rework, debugging, and firefighting

### What's Included

Each skill includes comprehensive documentation:

| Component | What You Get |
|-----------|--------------|
| **SKILL.md** | Detailed instructions Claude follows (25-36 KB each) |
| **README.md** | User documentation with examples (16-19 KB each) |
| **Templates** | 3-4 ready-to-use templates per skill (10-35 KB each) |
| **Examples** | Real-world scenarios and walkthroughs (20-27 KB each) |
| **CHANGELOG.md** | Version history and updates |
| **CONTRIBUTING.md** | Guidelines for improvements |

**Total content**: ~500 KB of professional software engineering guidance

**Created in**: Single afternoon using Claude Code subagents in parallel

**Quality**: Production-ready, tested structure, follows agent skills open standard

---

## Skill Ideas (Contributions Welcome!)

Here are some skills that would be valuable additions:

- **TDD Master**: Test-driven development workflow and red-green-refactor
- **Performance Optimizer**: Profiling and optimization strategies
- **Documentation Writer**: Clear, comprehensive documentation generation
- **Microservices Architect**: Microservices patterns and practices
- **DevOps Automation**: CI/CD and infrastructure as code
- **Accessibility Expert**: WCAG compliance and a11y best practices
- **Clean Code**: Robert Martin's Clean Code principles
- **Data Pipeline Designer**: ETL/ELT and data engineering patterns
- **Mobile First**: iOS/Android best practices and patterns
- **API Rate Limiter**: Rate limiting and quota management strategies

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
