# Contributing to Pathfinder

Thank you for your interest in improving the Pathfinder skill! This document explains how to contribute.

---

## What We're Looking For

### 1. Exploration Patterns & Techniques
- Better ways to navigate specific types of codebases
- Tech stack-specific exploration strategies (React, Django, Spring Boot, etc.)
- Techniques for understanding complex architectural patterns
- Methods for reverse-engineering legacy systems
- Strategies for exploring very large codebases (1000+ files)

### 2. Real-World Exploration Examples
- Complete walkthroughs of actual codebase explorations
- Before/after: "I was lost" → "Now I understand"
- Examples from diverse tech stacks and domains
- Different codebase sizes and complexities
- Open source projects used as exploration examples

### 3. Visual Diagram Improvements
- Better ASCII diagram templates
- More effective visualization techniques
- Tools for generating diagrams automatically
- Interactive diagram formats
- Mermaid.js or PlantUML integration

### 4. Templates & Frameworks
- Tech stack-specific documentation templates
- Architecture pattern templates (microservices, event-driven, etc.)
- Domain-specific exploration guides (fintech, healthcare, e-commerce)
- Onboarding checklist templates
- Code review preparation guides

### 5. Documentation Improvements
- Clarifications where the skill is confusing
- Better explanations of exploration techniques
- More examples of effective exploration flows
- Video walkthroughs of exploration process

---

## How to Contribute

### Reporting Issues

If the skill's exploration:
- ❌ Feels overwhelming with too much detail
- ❌ Misses important patterns or architecture insights
- ❌ Doesn't adapt well to your tech stack
- ❌ Produces unclear or confusing explanations
- ❌ Doesn't help build mental models effectively

**Please open an issue** with:
1. What codebase you were exploring (tech stack, size)
2. What you asked Pathfinder to do
3. What output you received
4. What was missing or unhelpful
5. What would have been more useful

### Suggesting Improvements

**Open an issue** or **pull request** with:
1. What you're improving (be specific)
2. Why it's better than the current approach
3. Examples of when to use it
4. Any tech stack or domain-specific considerations

### Adding New Content

#### Adding Exploration Patterns

Create or update files in `examples/` with:

```markdown
## Pattern Name

### Scenario
[Describe what type of codebase this applies to]

### Exploration Strategy
[Step-by-step approach]

### Example Walkthrough
[Show the technique in action]

### Visual Aids
[Diagrams, trees, or maps created]

### Insights Discovered
[What this technique revealed]

### When to Use
[Situations where this is most effective]
```

#### Adding Templates

Add new templates to `templates/` with:
- Clear section headings
- Examples of what to fill in
- Guidance on when to use this template
- Both comprehensive and quick-reference versions
- Visual diagram placeholders

#### Improving SKILL.md

When updating the core skill instructions (`SKILL.md`):
1. **Test thoroughly** - Try it with multiple codebase types
2. **Keep it structured** - Maintain the 10-step framework
3. **Provide examples** - Show exploration in action
4. **Use visual aids** - Include diagram examples
5. **Explain reasoning** - Help Claude understand WHY techniques work

---

## Contribution Guidelines

### Style Guide

**Exploration should be**:
- ✅ Systematic and structured (not random)
- ✅ Visual and diagram-heavy
- ✅ Progressive (broad to narrow)
- ✅ Educational (teach, don't just describe)
- ✅ Pattern-focused (conventions over details)
- ✅ Practical (actionable insights)

**Avoid**:
- ❌ Dumping entire file contents without explanation
- ❌ Overwhelming with too much detail too soon
- ❌ Using jargon without explaining it
- ❌ Skipping visual representations
- ❌ Random exploration without structure
- ❌ Focusing on implementation details before architecture

### Code of Conduct

- Be respectful and collaborative
- Focus on making exploration more effective
- Assume good intent from others
- Provide constructive feedback
- Welcome newcomers and diverse perspectives

### Testing Your Changes

Before submitting:

1. **Test with multiple codebases**
   - Small project (< 10 files)
   - Medium project (10-100 files)
   - Large project (100-1000 files)
   - Different tech stacks
   - Different architectural patterns

2. **Check that exploration**:
   - Builds understanding progressively
   - Creates helpful visual diagrams
   - Surfaces patterns and conventions
   - Identifies gotchas and technical debt
   - Feels like a knowledgeable guide

3. **Verify output quality**:
   - Diagrams are clear and accurate
   - Explanations are easy to understand
   - Examples are concrete and helpful
   - Mental models are accurate

---

## Contribution Process

### For Small Changes
(typos, clarifications, small improvements)

1. Fork the repository
2. Make your changes
3. Submit a pull request with:
   - Clear description of what changed
   - Why the change improves exploration

### For Large Changes
(new patterns, major restructuring, new templates)

1. **Open an issue first** to discuss
2. Get feedback on the approach
3. Implement the changes
4. Submit PR with:
   - Link to the issue
   - Examples of improvement in action
   - Testing you performed (what codebases you tried it on)

---

## What Makes a Good Contribution?

### ✅ Great Contributions

**Example 1: Tech Stack-Specific Pattern**
```
Added: React/Redux exploration pattern

Includes:
- Component hierarchy visualization
- State flow tracing (actions → reducers → store → components)
- Common patterns in React codebases (HOCs, hooks, context)
- How to understand Redux middleware chains

Tested with: 3 open-source React apps (small, medium, large)
Result: Reduced exploration time from 3 hours to 45 minutes
```

**Example 2: Improved Visualization**
```
Updated: Architecture diagram format

Changes:
- Added color-coding for layer types (controllers, services, data)
- Included dependency direction arrows
- Added legend explaining symbols
- Simplified complex diagrams into multiple views

Why better: Easier to understand at a glance, less overwhelming
Example: [Attached before/after diagrams]
```

**Example 3: Real-World Example**
```
Added: Exploring a microservices architecture example

Shows actual walkthrough of:
- Mapping service boundaries
- Understanding inter-service communication
- Tracing requests across services
- Identifying shared dependencies
- Documenting deployment architecture

Codebase: Open-source e-commerce platform (GitHub link)
Demonstrates: Discovery of non-obvious service dependencies
Value: Template for exploring any microservices system
```

### ❌ Less Helpful Contributions

**Example 1: Too Generic**
```
Added generic exploration tips
```
**Why**: Not specific enough, doesn't improve understanding

**Example 2: Too Specific**
```
Added exploration pattern for exactly my company's codebase
```
**Why**: Not reusable by others, too narrow

**Example 3: Adds Complexity**
```
Added 20 new steps to the exploration framework
```
**Why**: Makes exploration more overwhelming, defeats purpose

---

## Areas We Need Help

### High Priority

1. **Tech Stack-Specific Patterns**
   - React/Redux/Next.js applications
   - Django/Flask Python web apps
   - Spring Boot Java applications
   - Rails Ruby applications
   - Go microservices
   - Rust systems programming
   - Mobile apps (React Native, Swift, Kotlin)

2. **Architecture Pattern Guides**:
   - Microservices exploration
   - Event-driven systems
   - Serverless architectures
   - Monorepo navigation
   - Plugin/extension architectures

3. **Large Codebase Strategies**:
   - Exploring 1000+ file codebases
   - Identifying critical paths in huge systems
   - Finding entry points in sprawling codebases
   - Prioritizing what to explore first

### Medium Priority

4. **Better Visual Tools**:
   - Mermaid.js diagram templates
   - PlantUML integration
   - Interactive architecture diagrams
   - Automated dependency graph generation

5. **Domain-Specific Guides**:
   - Fintech/banking systems
   - Healthcare/medical systems
   - E-commerce platforms
   - Real-time systems
   - Data pipelines and ETL

6. **Improved Templates**:
   - API documentation from exploration
   - Architecture Decision Records (ADRs)
   - Onboarding checklists by role
   - Code review preparation guides

### Lower Priority

7. **Documentation**:
   - Video walkthrough of exploration process
   - Blog post with real examples
   - Integration with other skills
   - Community showcase of explorations

---

## Exploration Example Template

When contributing exploration examples, use this format:

```markdown
# Exploring [Type of Codebase]

## Codebase Details
- **Type**: [E.g., REST API, React SPA, Microservices]
- **Tech Stack**: [Languages, frameworks, databases]
- **Size**: [Number of files/lines of code]
- **Domain**: [E-commerce, social media, etc.]
- **Source**: [Link if open source, or anonymized]

## Initial State
"I just cloned this repo. I have no idea how it works."

## Exploration Process

### Step 1: High-Level Overview
[What you did, what you discovered]

**Commands used**:
```
ls -la
cat README.md
cat package.json
```

**Discoveries**:
- Tech stack: ...
- Main directories: ...
- Entry point: ...

**Diagram created**:
```
[ASCII diagram of directory structure]
```

### Step 2: [Continue for each exploration step]

## Key Insights
- [Important pattern discovered]
- [Gotcha surfaced]
- [Architecture decision understood]

## Time Taken
- High-level overview: 15 minutes
- Deep dive into auth: 30 minutes
- Total: 45 minutes

## Mental Model Built
[Describe your final understanding]

## Would Have Taken Without Pathfinder
Estimated: 3-4 hours of random file browsing
```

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
- **Real-time**: [If you have a Discord/Slack]

---

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

## Thank You!

Every contribution makes this skill more helpful for developers exploring unfamiliar code. Whether you're sharing an exploration pattern, improving a diagram, or fixing a typo, your help is appreciated!

**Remember**: The goal is to help developers go from "I'm lost" to "I understand" faster and more effectively.
