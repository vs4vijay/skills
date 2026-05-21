# Pathfinder

**Version**: 1.0.0
**Status**: ✅ Ready to use

A Claude Code skill that helps developers understand unfamiliar codebases through systematic exploration. Claude acts as an expert technical guide who maps complex systems, explains architecture, and accelerates onboarding to new projects.

## What is This?

The Pathfinder skill transforms the intimidating experience of exploring unfamiliar code into a guided journey of discovery.

By activating this skill, Claude will:
- Systematically explore codebases using proven patterns
- Create visual maps and diagrams of system architecture
- Trace data flows from request to response
- Surface non-obvious patterns, conventions, and gotchas
- Build progressive understanding from high-level to deep details
- Accelerate onboarding to new projects

Think of it as having an experienced developer give you a comprehensive tour of a codebase, showing you not just WHERE things are, but HOW they work and WHY they're structured that way.

## Why Use This?

**The Problem**: When joining a new project or exploring unfamiliar code, developers face:
- "Where do I even start?"
- "How does this feature actually work?"
- "What are the conventions and patterns here?"
- "Why is the code organized this way?"
- Hours of random file exploration with no systematic approach

**The Solution**: Pathfinder provides a structured 10-step exploration framework that builds understanding progressively.

**Real Impact**:
- ✅ Go from "I'm lost" to "I understand" in hours instead of weeks
- ✅ Build accurate mental models of complex systems
- ✅ Discover gotchas and technical debt before they bite you
- ✅ Learn conventions and patterns to match team's code style
- ✅ Confidently make changes without breaking things
- ✅ Reduce onboarding time for new team members

## When to Use

**Great for:**
- 🗺️ Exploring unfamiliar codebases for the first time
- 🎓 Onboarding to a new project or team
- 🔍 Understanding how specific features work end-to-end
- 🏛️ Creating architecture documentation for existing systems
- 🏚️ Investigating legacy or inherited codebases
- 🐛 Debugging complex issues requiring system understanding
- 📚 Learning from well-architected codebases

**Skip for:**
- Simple file searches ("where is X defined?")
- Code reviews of specific PRs
- Writing new features (use after understanding the codebase)
- Debugging simple bugs you already understand

## How to Use

### Automatic Activation

Claude will automatically use this skill when you ask to explore or understand code.

Example:
```
You: "I just inherited this Express API codebase. Help me understand it."

Claude: [Activates Pathfinder skill]
Let me guide you through this codebase systematically.

📦 High-Level Overview:

System: REST API for task management
Tech Stack: Node.js + Express, MongoDB, Redis, JWT auth

Directory Structure:
src/
├── routes/      - API endpoints
├── controllers/ - Request handlers
├── services/    - Business logic
└── models/      - Mongoose schemas

[Continues with progressive exploration...]
```

### Explicit Activation

You can explicitly request this skill:

```
You: "Use pathfinder to explore this codebase"

You: "Give me a tour of how this React app is structured"

You: "Map out the architecture of this system"

You: "Trace how authentication works in this code"
```

### Focused Exploration

Ask for specific deep dives:

```
You: "How does user authentication work in this app?"
→ Pathfinder traces auth flow from login to token validation

You: "What's the overall architecture?"
→ Pathfinder creates architecture diagram with layers and patterns

You: "How do I add a new API endpoint?"
→ Pathfinder shows the pattern and walks through the steps
```

## What You'll Get

### Structured Exploration Framework

Pathfinder uses a proven 10-step framework:

1. **High-Level Overview** - Tech stack, structure, purpose
2. **Entry Points & Initialization** - How the app starts
3. **Core Architecture Patterns** - Design patterns and conventions
4. **Data Flow & Request Lifecycle** - End-to-end request tracing
5. **Key Components & Modules** - Critical pieces and responsibilities
6. **External Dependencies** - APIs, libraries, services
7. **Configuration & Environment** - Settings, feature flags, env vars
8. **Testing Strategy** - How tests are organized, mocking patterns
9. **Common Development Tasks** - How to add features, debug, deploy
10. **Gotchas & Technical Debt** - Footguns, quirks, areas needing work

### Visual Diagrams

Not just code dumps - rich visual representations:

**Architecture Diagrams**:
```
┌─────────────┐
│   Client    │
└──────┬──────┘
       │
┌──────▼─────────┐
│  Controllers   │  ← routes/
└──────┬─────────┘
       │
┌──────▼─────────┐
│   Services     │  ← services/
└──────┬─────────┘
       │
┌──────▼─────────┐
│  Repositories  │  ← models/
└──────┬─────────┘
       │
┌──────▼─────────┐
│    Database    │
└────────────────┘
```

**Sequence Diagrams**:
```
Client     Controller    Service     Database
  │            │            │            │
  ├─POST───────→           │            │
  │            ├─process───→            │
  │            │            ├─query─────→
  │            │            ←─results───┤
  │            ←─response───┤            │
  ←─200 OK─────┤            │            │
```

**Directory Trees**:
```
src/
├── api/
│   ├── routes/           # HTTP route definitions
│   ├── controllers/      # Request handlers
│   └── middleware/       # Express middleware
├── services/             # Business logic layer
├── models/               # Database models
└── config/               # Configuration files
```

### Progressive Understanding

Pathfinder builds understanding layer by layer:

```
Level 1: "This is an e-commerce API built with Express"
         ↓
Level 2: "It has products, orders, users, and payments"
         ↓
Level 3: "Orders flow through Controllers → Services → Repositories"
         ↓
Level 4: "Here's exactly what happens when you POST /orders"
         ↓
Level 5: "Notice the transaction handling and rollback logic here"
```

### Gotcha Surfacing

Pathfinder highlights non-obvious behavior and technical debt:

```
⚠️ Gotchas:

1. Order Totals Are Cached
   - Location: services/OrderService.js:calculateTotal()
   - Issue: Redis cache not invalidated on price changes
   - Workaround: Manual cache clear or wait 5min TTL
   - TODO: Invalidate cache on price updates

2. Auth Token Expiration Not Enforced
   - Location: middleware/auth.js
   - Risk: Tokens live forever in production
   - Fix: Set ENFORCE_TOKEN_EXPIRY=true in .env
```

## Exploration Examples

### Example 1: Complete System Tour

**You**: "I'm new to this codebase. Give me a comprehensive tour."

**Pathfinder**:
1. Analyzes README, package.json, directory structure
2. Creates high-level system overview with tech stack
3. Shows entry points and initialization flow
4. Maps architecture patterns (MVC, layered, etc.)
5. Traces sample request flow end-to-end
6. Identifies key modules and their responsibilities
7. Documents external dependencies and integrations
8. Shows how to run, test, and deploy
9. Surfaces gotchas and technical debt
10. Provides onboarding guide for new developers

### Example 2: Feature Deep Dive

**You**: "How does authentication work in this app?"

**Pathfinder**:
1. Identifies auth-related files and modules
2. Traces login flow: POST /auth/login → validation → password check → JWT generation
3. Traces token validation flow: middleware → JWT verify → user lookup → request handling
4. Shows where user sessions are stored (Redis, DB, JWT claims)
5. Documents logout, password reset, token refresh flows
6. Highlights security considerations and gotchas
7. Creates sequence diagram of authentication process

### Example 3: Architecture Documentation

**You**: "Create architecture documentation for this system."

**Pathfinder**:
1. Analyzes overall architecture pattern (microservices, monolith, etc.)
2. Creates layer diagram showing separation of concerns
3. Documents design patterns used (Repository, Factory, etc.)
4. Maps module dependencies and data flow
5. Lists external integrations (APIs, databases, queues)
6. Documents configuration and deployment architecture
7. Highlights architectural decisions and trade-offs
8. Creates comprehensive architecture overview document

## Communication Style

Pathfinder explains code like a knowledgeable colleague:

❌ **Bad**: "This file contains service layer logic implementing business rules using the repository pattern."

✅ **Good**: "Think of services as chefs in a kitchen. They coordinate ingredients (repositories) to create dishes (features). They know the recipes (business logic) but delegate the actual ingredient fetching to repositories."

❌ **Bad**: "The system uses middleware functions."

✅ **Good**: "Middleware is like airport security checkpoints. Each one checks something (auth, validation, rate limiting) before you can proceed to your destination (the controller)."

### Progressive Disclosure

Pathfinder starts broad and narrows down:

```
First: "This is an e-commerce API"
Then: "It has 3 main layers: controllers, services, repositories"
Then: "Here's how a request flows through those layers"
Finally: "Notice this specific error handling pattern"
```

### Visual-First Approach

Uses diagrams, trees, and tables liberally:
- ASCII diagrams for architecture
- Sequence diagrams for flows
- Directory trees for structure
- Tables for comparisons
- Component maps for relationships

## Templates Included

Pathfinder includes 4 comprehensive templates:

### 1. Codebase Map Template
(`templates/codebase-map.md`)

High-level system overview covering:
- System purpose and tech stack
- Directory structure and organization
- Entry points and initialization
- Key modules and their roles
- Development setup and common tasks

Use when: First exploring a new codebase

### 2. Architecture Overview Template
(`templates/architecture-overview.md`)

Detailed architectural documentation:
- Architecture patterns and style
- Layer separation and boundaries
- Design patterns used
- Module dependencies
- Data flow and request lifecycle
- External integrations
- Technical decisions and trade-offs

Use when: Creating architecture documentation

### 3. Data Flow Diagram Template
(`templates/data-flow-diagram.md`)

Request/response tracing guide:
- Request lifecycle step-by-step
- Data transformations at each layer
- Error handling flows
- Side effects and state changes
- Visual sequence diagrams

Use when: Understanding how features work end-to-end

### 4. Onboarding Guide Template
(`templates/onboarding-guide.md`)

New developer quickstart:
- Setup instructions
- Development workflow
- Common tasks (build, test, deploy)
- Code conventions and patterns
- Gotchas and tips
- Who to ask for help

Use when: Onboarding new team members

## Skill Philosophy

### Inspired By

This skill embodies how experienced developers explore unfamiliar code:

1. **Structure over randomness** - Systematic exploration beats random file browsing
2. **Patterns over details** - Understand conventions before diving into specifics
3. **Visual over textual** - Diagrams build mental models faster than text
4. **Progressive over comprehensive** - Start broad, zoom in where needed
5. **Teach over describe** - Explain WHY, not just WHAT

### What It's NOT

- ❌ A code dump tool (doesn't just show file contents)
- ❌ A search engine (use Grep/Glob for that)
- ❌ A code review tool (use for understanding, not critiquing)
- ❌ An automatic documentation generator (guides exploration, doesn't replace thinking)

### What It IS

- ✅ A systematic exploration framework
- ✅ A visual architecture mapping tool
- ✅ An onboarding accelerator
- ✅ A pattern recognition guide
- ✅ A gotcha discovery system
- ✅ A mental model builder

## Integration with Other Skills

Works great with:

- **Clarity**: First understand the codebase (Pathfinder), then clarify requirements (Clarity) before building
- **10x Engineer**: Explore to learn patterns (Pathfinder), then implement following those patterns (10x)
- **TDD Master**: Understand testing strategy (Pathfinder), then write tests (TDD)
- **API Designer**: Map existing API patterns (Pathfinder), then design new endpoints consistently

## Installation

### Via Claude Code

1. Clone this repository or copy the `pathfinder` folder
2. Place in your Claude Code skills directory:
   ```bash
   cp -r pathfinder ~/.claude/skills/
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
- ✅ Start with high-level overview before diving deep
- ✅ Ask for specific flows when you need to understand features
- ✅ Request visual diagrams for complex architecture
- ✅ Explore incrementally - you don't need to understand everything at once
- ✅ Ask follow-up questions to go deeper

### Don't:
- ❌ Try to understand every file immediately
- ❌ Skip the high-level overview
- ❌ Get lost in implementation details too early
- ❌ Forget to ask about gotchas and technical debt

### Get the Most Value

After exploration:
1. **Save the maps** - Document architecture diagrams for your team
2. **Update onboarding docs** - Use discoveries to improve new developer experience
3. **Create decision logs** - Document why the architecture is this way
4. **Share learnings** - Help others understand the codebase faster
5. **Contribute back** - Fix gotchas you discover, pay down technical debt

## Real-World Success Stories

### Before Pathfinder:
```
Developer joins new team
→ Spends 2 weeks randomly browsing files
→ Still confused about how things work
→ Makes changes that break unwritten conventions
→ Gets feedback: "We don't do it that way here"
→ Frustration and slow ramp-up
```

### After Pathfinder:
```
Developer joins new team
→ Uses Pathfinder to explore codebase (2-3 hours)
→ Understands architecture, patterns, and conventions
→ Identifies key modules and data flows
→ Makes changes following established patterns
→ Productive from day one
→ Confident and aligned with team
```

### Example Impact:
```
User: "I need to debug this payment issue but I'm new to this codebase"

Pathfinder:
1. Maps payment flow: Checkout → Payment Service → Stripe API → Database
2. Shows where each step logs errors
3. Highlights common payment gotchas
4. Points to similar bugs fixed in the past

Result: User fixes bug in 30 minutes instead of days of wandering
```

## Use Cases

### 1. Joining a New Team
Use Pathfinder to:
- Understand the codebase architecture
- Learn team conventions and patterns
- Identify key modules and their purposes
- Accelerate ramp-up time from weeks to days

### 2. Debugging Complex Issues
Use Pathfinder to:
- Trace request flow to find where bugs occur
- Understand component interactions
- Identify side effects and state changes
- Surface non-obvious behavior

### 3. Adding Features
Use Pathfinder to:
- Learn existing patterns before building new features
- Find similar features to use as templates
- Understand where new code should live
- Follow established conventions

### 4. Creating Documentation
Use Pathfinder to:
- Generate architecture documentation
- Create onboarding guides
- Document data flows and patterns
- Surface technical debt for planning

### 5. Code Archaeology
Use Pathfinder to:
- Understand legacy codebases
- Reverse-engineer undocumented systems
- Discover implicit knowledge and conventions
- Plan modernization efforts

## Examples Directory

See `examples/exploration-examples.md` for detailed walkthroughs:

- Exploring an Express REST API
- Understanding a React/Redux application
- Mapping a microservices architecture
- Reverse-engineering a legacy PHP system
- Documenting a Python data pipeline

Each example shows the complete exploration process from "I'm lost" to "I understand."

## Contributing

Found this skill helpful? Ways to contribute:

- **Share exploration patterns** - Techniques that work well for specific tech stacks
- **Add examples** - Real exploration walkthroughs from different codebases
- **Improve templates** - Better formats for documentation
- **Report issues** - Cases where exploration wasn't helpful

See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

## Resources

- [SKILL.md](SKILL.md) - Full instructions Claude follows
- [Templates](templates/) - Structured exploration and documentation templates
- [Examples](examples/) - Real-world exploration walkthroughs

## FAQ

**Q: How long does a full codebase exploration take?**
A: For a medium-sized project (10-50 files), a high-level overview takes 15-30 minutes. Deep dives can take 1-3 hours depending on complexity.

**Q: Does Pathfinder create documentation automatically?**
A: No - Pathfinder guides exploration and creates visual maps interactively. You can save the output as documentation if desired.

**Q: Can I use this on very large codebases (1000+ files)?**
A: Yes, but focus on specific areas rather than exploring everything. Start with high-level overview, then deep dive into relevant modules.

**Q: What if the codebase has no README or documentation?**
A: Perfect use case! Pathfinder reverse-engineers the system by analyzing code structure, imports, and patterns.

**Q: Does it work for all programming languages?**
A: Yes - the exploration framework is language-agnostic. Pathfinder adapts to any tech stack.

## License

MIT License - See [LICENSE](../LICENSE) for details

## Feedback

This skill is designed to make exploring codebases faster and more effective. If the exploration:
- ❌ Feels overwhelming with too much information
- ❌ Misses important patterns or gotchas
- ❌ Doesn't match your mental model building process

Please open an issue! The goal is to help you understand code faster, not to confuse you.

---

**Remember**: The best way to learn a codebase is through structured exploration, not random file browsing. Pathfinder is your guide. 🗺️
