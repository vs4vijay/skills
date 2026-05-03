# Repository Structure

This document explains the organization of the skills repository.

## Directory Layout

```
skills/                          # Repository root
│
├── README.md                    # Main repository documentation
├── CONTRIBUTING.md              # How to contribute (applies to all skills)
├── LICENSE                      # Repository license
│
├── docs/                        # Project-level documentation
│   ├── INSTALLATION_GUIDE.md   # Detailed installation instructions
│   ├── EXAMPLE_SESSION.md      # Example of using skills with Claude
│   ├── OVERVIEW.md             # Navigation guide for 10x skill
│   └── STRUCTURE.md            # This file
│
└── 10x-engineer/               # The 10x Engineer skill
    ├── SKILL.md                # Core instructions (Claude reads this) ⭐
    ├── README.md               # Skill documentation (for users)
    ├── QUICK_REFERENCE.md      # Daily decision guide
    ├── skill.json              # Skill metadata
    ├── CHANGELOG.md            # Version history for this skill
    ├── CONTRIBUTING.md         # Contributing to this skill specifically
    │
    ├── templates/              # Reusable templates
    │   ├── pr-template.md      # Pull request descriptions
    │   ├── code-review-checklist.md  # Code review guide
    │   └── decision-log.md     # Document decisions
    │
    └── examples/               # Code examples
        ├── patterns.md         # 9 common patterns (good vs bad)
        └── automation-example.sh  # Bash automation script
```

## File Categories

### Repository-Level Files (in `skills/`)

**For all skills in the repository:**

- `README.md` - Overview of all skills, how to install and use them
- `CONTRIBUTING.md` - General guidelines for contributing any skill
- `LICENSE` - MIT License for the repository

**Purpose**: These apply to the entire skills repository, not just one skill.

### Documentation (in `skills/docs/`)

**Project-level documentation:**

- `INSTALLATION_GUIDE.md` - Comprehensive installation guide
- `EXAMPLE_SESSION.md` - Shows skills in action with Claude
- `OVERVIEW.md` - Visual guide to navigating the 10x skill
- `STRUCTURE.md` - This file explaining organization

**Purpose**: Documentation about using skills, not part of the skills themselves.

### Skill Files (in `skills/10x-engineer/`)

**Core skill files** (required for skill to work):

- `SKILL.md` ⭐ - Instructions Claude follows
- `README.md` - User-facing documentation
- `QUICK_REFERENCE.md` - Daily cheat sheet (referenced by SKILL.md)
- `skill.json` - Metadata
- `templates/` - Templates referenced by SKILL.md
- `examples/` - Examples referenced by SKILL.md

**Skill development files**:

- `CHANGELOG.md` - Version history for this skill
- `CONTRIBUTING.md` - How to contribute to this skill

**Purpose**: Everything needed for the 10x Engineer skill to function, plus maintenance docs.

## What Claude Reads

### Primary Source

**SKILL.md** is the main file Claude Code reads to understand how to apply the skill.

### Referenced Resources

SKILL.md references:
- `templates/pr-template.md` - When creating PRs
- `templates/code-review-checklist.md` - When reviewing code
- `templates/decision-log.md` - When documenting decisions
- `examples/patterns.md` - When showing code examples
- `examples/automation-example.sh` - When discussing automation
- `QUICK_REFERENCE.md` - For quick decision trees

## What Users Read

### Getting Started

1. **skills/README.md** - Understand what skills are, see available skills
2. **10x-engineer/README.md** - Learn about this specific skill
3. **docs/INSTALLATION_GUIDE.md** - Install and configure

### Daily Use

1. **10x-engineer/QUICK_REFERENCE.md** ⭐ - Keep this open for quick decisions
2. **10x-engineer/templates/** - Use when creating PRs, reviews, docs
3. **10x-engineer/examples/patterns.md** - Reference when coding

### Deep Dive

1. **docs/EXAMPLE_SESSION.md** - See it in action
2. **docs/OVERVIEW.md** - Understand how files connect
3. **10x-engineer/SKILL.md** - See what Claude sees

### Contributing

1. **skills/CONTRIBUTING.md** - General contribution guidelines
2. **10x-engineer/CONTRIBUTING.md** - Skill-specific guidelines
3. **10x-engineer/CHANGELOG.md** - See version history

## Why This Structure?

### Separation of Concerns

- **Repository files** (`skills/`) - About the collection of skills
- **Documentation** (`skills/docs/`) - How to use skills (not part of skills)
- **Skill files** (`skills/10x-engineer/`) - The actual skill that Claude uses

### Scalability

When adding more skills:

```
skills/
├── README.md              # Lists all skills
├── CONTRIBUTING.md        # Applies to all
├── docs/                  # Shared documentation
├── 10x-engineer/          # Skill 1
├── tdd-master/            # Skill 2 (future)
└── api-designer/          # Skill 3 (future)
```

Each skill is self-contained. Shared docs go in `docs/`.

### Clarity

**For Claude**:
- Reads `10x-engineer/SKILL.md`
- Accesses `templates/` and `examples/` when needed
- Doesn't need docs/ (that's for humans)

**For Users**:
- Skills are in their own directories
- Documentation is clearly separated
- Templates and examples are easily found

**For Contributors**:
- CONTRIBUTING.md at repo level for general guidelines
- Skill-specific CONTRIBUTING.md for details
- Clear where to add new skills

## Quick Reference

| Need to... | Look in... |
|-----------|-----------|
| Understand all skills | `skills/README.md` |
| Use 10x skill | `10x-engineer/README.md` |
| Quick decisions | `10x-engineer/QUICK_REFERENCE.md` |
| Create PR | `10x-engineer/templates/pr-template.md` |
| Review code | `10x-engineer/templates/code-review-checklist.md` |
| See code examples | `10x-engineer/examples/patterns.md` |
| Install skills | `docs/INSTALLATION_GUIDE.md` |
| See usage example | `docs/EXAMPLE_SESSION.md` |
| Contribute skill | `skills/CONTRIBUTING.md` |
| Contribute to 10x | `10x-engineer/CONTRIBUTING.md` |
| Track versions | `10x-engineer/CHANGELOG.md` |

## Adding a New Skill

1. Create directory: `skills/your-skill-name/`
2. Required files:
   - `SKILL.md` (instructions for Claude)
   - `README.md` (user documentation)
   - `skill.json` (metadata)
3. Optional but recommended:
   - `templates/` (reusable templates)
   - `examples/` (code examples)
   - `QUICK_REFERENCE.md` (daily guide)
   - `CHANGELOG.md` (version history)
   - `CONTRIBUTING.md` (contribution guidelines)
4. Update `skills/README.md` to list your skill
5. Submit PR

See `skills/CONTRIBUTING.md` for details.

---

This structure keeps things organized, scalable, and easy to navigate for both humans and Claude Code. 🚀
