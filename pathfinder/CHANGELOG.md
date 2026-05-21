# Changelog

All notable changes to the Pathfinder skill will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-05-21

### Added
- Initial release of Pathfinder skill
- 10-step exploration framework:
  - High-Level Overview (tech stack, structure, purpose)
  - Entry Points & Initialization (startup flow)
  - Core Architecture Patterns (design patterns, conventions)
  - Data Flow & Request Lifecycle (end-to-end tracing)
  - Key Components & Modules (responsibilities, dependencies)
  - External Dependencies & Integrations (APIs, libraries, services)
  - Configuration & Environment (env vars, feature flags)
  - Testing Strategy & Patterns (test organization, mocking)
  - Common Development Tasks (how to add features, debug, deploy)
  - Gotchas & Technical Debt (footguns, quirks, legacy patterns)
- Exploration techniques:
  - Progressive disclosure (broad to narrow)
  - Follow the breadcrumbs (trace imports and calls)
  - Pattern recognition (identify conventions)
  - Boundary mapping (module boundaries)
  - Data model exploration (understand data structures)
- Visual output formats:
  - ASCII architecture diagrams
  - Sequence diagrams for flows
  - Directory trees with annotations
  - Component maps showing responsibilities
  - Module dependency graphs
- 3 detailed examples:
  - Exploring an unfamiliar Express API
  - Understanding data flow in detail
  - Creating architecture overview
- Templates:
  - Codebase Map Template (high-level system overview)
  - Architecture Overview Template (detailed architectural documentation)
  - Data Flow Diagram Template (request/response tracing)
  - Onboarding Guide Template (new developer quickstart)
- Examples:
  - Exploration walkthroughs for different codebase types
- CONTRIBUTING.md with contribution guidelines
- skill.json with metadata and 30+ activation patterns
- Comprehensive README with use cases and philosophy

### Philosophy
- Act as expert technical guide and software archaeologist
- Build progressive understanding from high-level to details
- Make implicit patterns and conventions explicit
- Use visual aids liberally (diagrams, trees, maps)
- Teach through analogies and metaphors
- Surface gotchas and technical debt proactively

### Features
- Systematic codebase exploration (not random browsing)
- Visual architecture mapping with ASCII diagrams
- End-to-end request flow tracing
- Pattern and convention discovery
- Gotcha and technical debt surfacing
- Onboarding acceleration
- Documentation template generation
- Progressive complexity building
- Language-agnostic framework

---

## [Unreleased]

### Planned
- Tech stack-specific exploration patterns (React, Django, Rails, Spring Boot)
- Large codebase strategies (1000+ files)
- Microservices architecture exploration patterns
- Event-driven system mapping techniques
- Database schema visualization
- API contract documentation generation
- Interactive exploration mode (guided questions)
- Integration with LSP for jump-to-definition during exploration
- Code quality insights during exploration
- Architecture anti-pattern detection
- Performance bottleneck identification
- Security vulnerability surface mapping

---

## How to Use This Changelog

### For Users
Check here to see:
- What's new in each version
- What changed and why
- When to upgrade

### For Contributors
When contributing:
1. Add your changes to `[Unreleased]` section
2. Use categories: Added, Changed, Deprecated, Removed, Fixed, Security
3. Be specific about what changed and why it's better

---

## Version History

- **1.0.0** (2026-05-21) - Initial release

---

## Feedback

Found issues or have suggestions? Open an issue on GitHub!
