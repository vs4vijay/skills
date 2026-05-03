# 10x Engineer Skill - Complete Overview

Visual guide to understanding and using this skill.

## 📁 File Structure & Purpose

```
10x-engineer/
│
├── 📘 SKILL.md                          ⭐ CORE: Claude reads this
│   └─→ References all templates & examples below
│
├── 📖 README.md                         📚 For users: What is this skill?
├── ⚡ QUICK_REFERENCE.md               🔥 Daily cheat sheet: Quick decisions
├── 🚀 INSTALL.md                        💿 How to install and use
├── 📝 EXAMPLE_SESSION.md                💡 See it in action
├── 📊 OVERVIEW.md                       🗺️ This file (navigation guide)
│
├── 📋 templates/                        📄 Reusable templates
│   ├── pr-template.md                  ✍️ Write great PR descriptions
│   ├── code-review-checklist.md        ✅ Review effectively
│   └── decision-log.md                 📖 Document decisions
│
├── 💻 examples/                         🎯 Real code examples
│   ├── patterns.md                     📚 9 patterns: simple vs over-engineered
│   └── automation-example.sh           🤖 Bash automation script
│
├── ⚙️ skill.json                        🏷️ Metadata
├── 📜 CHANGELOG.md                      📅 Version history
└── 🤝 CONTRIBUTING.md                   🌟 How to contribute
```

---

## 🎯 How Files Work Together

### For Claude Code (AI)

```
When user asks for help
         ↓
   Reads SKILL.md  ← Core principles and guidelines
         ↓
   Identifies scenario (PR, review, implementation, etc.)
         ↓
   References relevant resource:
         ├─→ templates/pr-template.md (creating PRs)
         ├─→ templates/code-review-checklist.md (reviewing code)
         ├─→ templates/decision-log.md (architectural decisions)
         ├─→ examples/patterns.md (code examples)
         ├─→ QUICK_REFERENCE.md (quick decisions)
         └─→ examples/automation-example.sh (automation ideas)
         ↓
   Applies 10x principles + shows relevant template/example
         ↓
   Helps user with context-aware guidance
```

### For Developers (Humans)

```
Want to understand the skill?
    → Read README.md

Need quick daily guidance?
    → Use QUICK_REFERENCE.md (bookmark this!)

Want to install it?
    → Follow INSTALL.md

Creating a PR?
    → Use templates/pr-template.md

Reviewing code?
    → Follow templates/code-review-checklist.md

Making big decision?
    → Document with templates/decision-log.md

Wondering "should I abstract this?"
    → Check examples/patterns.md Pattern 3

Want to see it in action?
    → Read EXAMPLE_SESSION.md

Want to contribute?
    → Read CONTRIBUTING.md
```

---

## 🔄 Common Workflows

### Workflow 1: Implementing a Feature

```
1. User: "Implement feature X"
2. Claude (reads SKILL.md):
   - Asks clarifying questions first
   - Applies ruthless simplicity principle
   - References examples/patterns.md to avoid over-engineering
3. Implementation with 10x principles
4. Claude suggests using templates/pr-template.md for PR
```

### Workflow 2: Code Review

```
1. User: "Review this PR"
2. Claude (reads SKILL.md):
   - Applies templates/code-review-checklist.md
   - Categorizes: Must-fix (blocking) vs Nice-to-have
   - References examples/patterns.md for suggestions
3. Comprehensive review with 10x mindset
4. Recommends approve or request changes
```

### Workflow 3: Should I...? Questions

```
1. User: "Should I create an abstraction?"
2. Claude (reads SKILL.md):
   - References QUICK_REFERENCE.md decision tree
   - Applies three-strikes rule
   - Shows examples/patterns.md Pattern 3
3. Clear recommendation with reasoning
```

### Workflow 4: Documentation

```
1. User: "How should I document this decision?"
2. Claude (reads SKILL.md):
   - Suggests templates/decision-log.md
   - Helps fill it out
   - Emphasizes helping future teammates
3. Decision documented for team
```

---

## 🎓 Learning Path

### For New Users

**Day 1: Understand the philosophy**
1. Read [README.md](README.md) (10 min)
2. Skim [EXAMPLE_SESSION.md](EXAMPLE_SESSION.md) (5 min)
3. Start using Claude with the skill active

**Day 2-3: Reference during work**
1. Keep [QUICK_REFERENCE.md](QUICK_REFERENCE.md) open
2. Use decision trees for "should I...?" questions
3. Try a template (PR or code review)

**Week 2: Deep dive**
1. Read [examples/patterns.md](examples/patterns.md) thoroughly
2. Understand the 9 common patterns
3. Internalize the three-strikes rule

**Ongoing: Contribute**
1. Add your team's patterns
2. Customize templates
3. Share improvements via [CONTRIBUTING.md](CONTRIBUTING.md)

### For Teams

**Onboarding new developers:**
```bash
# Share these 3 files:
1. README.md           - Philosophy
2. QUICK_REFERENCE.md  - Daily guide
3. examples/patterns.md - Concrete examples
```

**During code reviews:**
```bash
# Reference:
templates/code-review-checklist.md

# Link in PR comments:
"See templates/pr-template.md for writing better PR descriptions"
```

**For architectural decisions:**
```bash
# Document with:
templates/decision-log.md

# Store in:
docs/decisions/ (in your repo)
```

---

## 🔗 Key Connections

### SKILL.md → Everything

The core SKILL.md file connects to:

- **Templates**: Tells Claude when to suggest them
- **Examples**: References specific patterns
- **Quick Reference**: Points to decision trees
- **Principles**: Defines what 10x means

### Templates ↔ Examples

- **PR Template** references code quality patterns
- **Code Review Checklist** references examples/patterns.md
- **Decision Log** shows examples inline

### Everything → 10x Philosophy

All files reinforce:
- Team multiplication over individual speed
- Simplicity over complexity
- Clear communication
- Ship fast with confidence

---

## 📊 Cheat Sheet: Which File When?

| Situation | Use This File |
|-----------|---------------|
| Setting up skill | `INSTALL.md` |
| Understanding 10x | `README.md` |
| Daily work questions | `QUICK_REFERENCE.md` ⭐ |
| Creating PR | `templates/pr-template.md` |
| Reviewing code | `templates/code-review-checklist.md` |
| Big decision | `templates/decision-log.md` |
| Code examples | `examples/patterns.md` |
| Automation ideas | `examples/automation-example.sh` |
| See it in action | `EXAMPLE_SESSION.md` |
| Contributing | `CONTRIBUTING.md` |
| Version history | `CHANGELOG.md` |

---

## 🎯 Success Metrics

You'll know the skill is working when you:

### As an Individual
- [ ] Ask "do I really need this abstraction?" before creating it
- [ ] Write clear PR descriptions that get quick approvals
- [ ] Complete code reviews in <30 minutes with clear feedback
- [ ] Document decisions for future teammates
- [ ] Ship working code faster (less perfectionism)

### As a Team
- [ ] PRs merge faster (clear descriptions = quick reviews)
- [ ] Fewer questions about "why did we do this?" (documented decisions)
- [ ] Onboarding easier (patterns are consistent and documented)
- [ ] Less over-engineered code (three strikes rule applied)
- [ ] Better team velocity (everyone unblocking each other)

---

## 🚀 Quick Start

```bash
# 1. Ensure skill is accessible (see INSTALL.md)

# 2. Bookmark for daily use:
open QUICK_REFERENCE.md

# 3. Try it out:
# Ask Claude: "Help me implement [feature] using 10x principles"

# 4. Use templates:
# "Create a PR description using the template"
# "Review this code with the checklist"

# 5. Reference examples:
# "Show me the pattern for abstractions"
```

---

## 💡 Pro Tips

1. **Keep QUICK_REFERENCE.md open** while coding for instant decisions

2. **Link to templates in team docs**:
   ```markdown
   Our PR template: skills/10x-engineer/templates/pr-template.md
   ```

3. **Customize for your team** - edit SKILL.md to add team-specific patterns

4. **Share examples** - when you see good/bad patterns, add to examples/patterns.md

5. **Document decisions** - 5 minutes now saves hours of confusion later

6. **Review together** - use the checklist in pair/mob code reviews

---

## 🔄 Maintenance

### Keeping the Skill Updated

- Update `CHANGELOG.md` with changes
- Bump version in `skill.json`
- Add new patterns to `examples/patterns.md`
- Improve templates based on usage
- Share learnings in `CONTRIBUTING.md`

### Growing the Skill

The skill gets better when you:
- Add team-specific examples
- Document anti-patterns you encounter
- Create new templates for common tasks
- Share automation scripts
- Contribute improvements back

---

## 📞 Support

**Questions?**
- Check [EXAMPLE_SESSION.md](EXAMPLE_SESSION.md) for usage examples
- See [INSTALL.md](INSTALL.md) for setup help
- Read [CONTRIBUTING.md](CONTRIBUTING.md) for contribution guidance

**Issues?**
- Open an issue on GitHub
- Suggest improvements via PR
- Share your use cases

---

## 🎯 Remember

The goal is **team multiplication**, not individual heroics.

Every file in this skill serves that purpose:
- **Templates** save the team time
- **Examples** prevent mistakes
- **Quick reference** speeds decisions
- **Documentation** helps future teammates

Use the skill. Customize it. Share it. Make your team 10x better. 🚀
