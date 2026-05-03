# Installation & Usage Guide

Quick guide to installing and using the 10x Engineer skill with Claude Code.

## Installation

### Method 1: Use the Repository

```bash
# From your GitHub directory (or preferred location)
cd S:/GitHub/skills

# The skill is already here in 10x-engineer/
# Claude Code will automatically discover it
```

### Method 2: Manual Installation

```bash
# Copy to Claude Code skills directory
cp -r 10x-engineer ~/.claude/skills/10x-engineer
```

### Method 3: Configure Custom Path

Edit `.claude/settings.json`:

```json
{
  "skills": {
    "paths": [
      "S:/GitHub/skills",
      "~/.claude/skills"
    ]
  }
}
```

## Verification

Check that the skill is recognized:

```bash
# List available skills
claude skills list

# Should show:
# 10x-engineer - Apply modern 10x engineer principles
```

## Usage

### Automatic Activation

The skill automatically activates when you:

```
Implement a new feature
Refactor existing code
Review pull requests
Optimize team workflows
Make architectural decisions
```

**Example prompts that trigger the skill**:

```
"Let's implement user authentication"
"Help me refactor this component"
"Review this PR for me"
"What's the best way to structure this?"
"Should I create an abstraction here?"
```

### Explicit Activation

You can explicitly request the skill:

```
"Use 10x engineer principles to implement..."
"Following 10x patterns, help me..."
"Apply 10x-engineer skill to review..."
```

### Quick Reference

While working, refer to:

```bash
# Quick decision guide
cat skills/10x-engineer/QUICK_REFERENCE.md

# Or open in your editor
code skills/10x-engineer/QUICK_REFERENCE.md
```

## What Changes?

With the skill active, Claude will:

### 1. Favor Simplicity

**Before**:
```typescript
// Might suggest complex abstraction
class UserService extends BaseService implements IUserService {
  // ... enterprise patterns
}
```

**After**:
```typescript
// Suggests simple, direct solution
export async function getUser(id: string): Promise<User> {
  return await db.users.findById(id)
}
```

### 2. Question Premature Abstraction

**Claude will ask**:
- "Do we have 3+ use cases for this abstraction?"
- "Can we keep this simpler for now?"
- "Should we extract this after we see the pattern?"

### 3. Focus on Team Impact

**Claude will suggest**:
- Clear PR descriptions that save reviewer time
- Documenting decisions for future teammates
- Automation that helps everyone
- Code that's easy to understand and modify

### 4. Validate at Boundaries Only

**Before**:
```typescript
function calculateTotal(items: Item[]): number {
  if (!items || !Array.isArray(items)) throw new Error()
  // ... more defensive checks
}
```

**After**:
```typescript
function calculateTotal(items: Item[]): number {
  return items.reduce((sum, item) => sum + item.price, 0)
}
// Trust TypeScript, validate at API boundaries only
```

### 5. Ship Working Code

**Claude will encourage**:
- Getting working code out first
- Iterating based on real feedback
- Measuring before optimizing
- Avoiding perfectionism

## Common Workflows

### Feature Implementation

```
You: "Implement user profile editing"

Claude (with 10x skill):
1. Asks clarifying questions first
2. Suggests simplest solution
3. Avoids over-engineering
4. Includes basic tests
5. Creates clear PR description
6. Documents key decisions
```

### Code Review

```
You: "Review this PR"

Claude (with 10x skill):
1. Checks for security issues (blocking)
2. Checks for bugs (blocking)
3. Suggests improvements (non-blocking)
4. Praises good patterns
5. Approves if "good enough"
```

### Refactoring

```
You: "This file is getting messy"

Claude (with 10x skill):
1. Asks if it's blocking progress
2. Suggests minimal necessary changes
3. Keeps tests passing
4. Doesn't mix refactoring with features
5. Documents why refactored
```

### Architecture Decisions

```
You: "Should I use Redis for caching?"

Claude (with 10x skill):
1. Asks about scale/requirements
2. Suggests simpler alternatives first
3. Presents trade-offs clearly
4. Recommends decision log
5. Focuses on team understanding
```

## Tips for Best Results

### Be Specific About Context

```
❌ "Write a user service"
✅ "Write a simple user lookup function - we have ~1000 users, no complex queries yet"
```

### Ask for 10x Thinking

```
"What's the simplest way to solve this?"
"Do I really need an abstraction here?"
"Is this over-engineered?"
"How can this help the whole team?"
```

### Use the Templates

```
"Create a PR description using the 10x template"
"Help me write a decision log for choosing PostgreSQL"
"Generate a code review checklist"
```

### Reference the Quick Guide

```
"Check the 10x quick reference - should I abstract this?"
"According to 10x principles, how should I handle this error?"
```

## Customization

### Adjusting for Your Team

Edit `SKILL.md` to add team-specific patterns:

```markdown
## Team Conventions

- We use Prisma for database access
- API routes follow REST conventions in /api
- Tests go in __tests__ directories
- We use GitHub Actions for CI
```

### Adding Your Examples

Add to `examples/patterns.md`:

```markdown
## Pattern: Our API Error Format

### ✅ Team Standard
[Your team's pattern]

### Why
[Your team's reasoning]
```

## Troubleshooting

### Skill Not Activating

1. Check skill is in a recognized path
2. Verify `SKILL.md` exists and is valid
3. Try explicit activation: "Use 10x-engineer skill"

### Too Prescriptive

If the skill is too opinionated for your team:

```json
// .claude/settings.json
{
  "skills": {
    "10x-engineer": {
      "enabled": true,
      "mode": "suggest" // vs "enforce"
    }
  }
}
```

### Conflicts with Team Standards

Edit `SKILL.md` to align with your team's practices. The skill is yours to customize!

## Next Steps

1. **Try it out**: Implement a feature with the skill active
2. **Review the templates**: See what resonates with your team
3. **Customize**: Adjust for your team's needs
4. **Share feedback**: Open issues or contribute improvements

## Resources

- [Quick Reference](QUICK_REFERENCE.md) - Daily decision guide
- [Templates](templates/) - PR, code review, decision logs
- [Examples](examples/) - Real-world patterns
- [Contributing](CONTRIBUTING.md) - Help improve the skill

---

## Quick Start Checklist

- [ ] Skill installed/accessible
- [ ] Verified with `claude skills list` (if available)
- [ ] Read [QUICK_REFERENCE.md](QUICK_REFERENCE.md)
- [ ] Tried implementing a feature
- [ ] Used a template (PR or code review)
- [ ] Customized for your team (optional)

Happy 10x-ing! 🚀
