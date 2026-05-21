# Changelog

All notable changes to the Snapshot skill will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-05-21

### Added
- Initial release of Snapshot skill
- Core test design framework with 10 test categories:
  - Happy Path Tests
  - Edge Cases & Boundary Values
  - Error Scenarios & Failure Modes
  - User Flows & State Transitions
  - Integration Tests
  - Performance & Load Tests
  - Security Tests
  - Accessibility Tests
  - Cross-Browser & Platform Tests
  - Regression Tests
- Test case format: Given/When/Then (BDD style)
- Test pyramid guidance (70% unit, 20% integration, 10% E2E)
- Risk-based prioritization matrix (P0, P1, P2, P3)
- Test data generation strategies
- Test coverage analysis framework
- 3 comprehensive examples:
  - User authentication test plan
  - Search feature test scenarios
  - File upload test cases
- Templates:
  - Test Plan Template
  - Test Cases Template
  - Test Data Template
  - E2E Scenarios Template
- Examples:
  - Test scenario examples for common features
- CONTRIBUTING.md with contribution guidelines
- skill.json with metadata and activation patterns
- Comprehensive README with usage examples

### Philosophy
- Act as senior QA engineer and test architect
- Design comprehensive test coverage before/during implementation
- Prioritize tests by risk and impact
- Follow test pyramid for balanced coverage
- Provide actionable, realistic test scenarios
- Think like a user and a hacker (what can go wrong?)

### Features
- Automatic activation for test-related requests
- Comprehensive test scenario generation across 10 categories
- BDD-style test case format (Given/When/Then)
- Test prioritization (P0 critical → P3 optional)
- Realistic test data examples
- Test plan summaries with effort estimation
- Coverage gap analysis

---

## [Unreleased]

### Planned
- Framework-specific test templates (Jest, Pytest, JUnit, etc.)
- API testing scenarios (REST, GraphQL, gRPC)
- Mobile app testing patterns (iOS, Android)
- Performance testing benchmarks and thresholds
- Accessibility testing checklist (WCAG 2.1 AA/AAA)
- Security testing with OWASP Top 10 coverage
- Database testing scenarios (migrations, constraints, transactions)
- Microservices testing patterns
- Contract testing examples (Pact, Spring Cloud Contract)
- Chaos engineering test scenarios
- Test data generation tools/scripts
- Visual regression testing guidance
- Load testing patterns (Locust, JMeter, k6)
- Integration with CI/CD pipelines
- Test metrics and reporting guidance

---

## How to Use This Changelog

### For Users
Check here to see:
- What's new in each version
- What test categories are covered
- When to upgrade

### For Contributors
When contributing:
1. Add your changes to `[Unreleased]` section
2. Use categories: Added, Changed, Deprecated, Removed, Fixed, Security
3. Be specific about what changed and why it improves test coverage

---

## Version History

- **1.0.0** (2026-05-21) - Initial release

---

## Feedback

Found missing test categories or have test scenario suggestions? Open an issue on GitHub!
