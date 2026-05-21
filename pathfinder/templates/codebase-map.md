# Codebase Map

**Project**: [Project Name]
**Tech Stack**: [Languages, frameworks, databases]
**Date**: [When this map was created]
**Explorer**: [Who created this map]

---

## System Overview

### Purpose
**What does this system do?**
[Brief description of the system's purpose and problem it solves]

**Who uses it?**
[Target users/audience]

**What's the scale?**
- Users: [number of users]
- Requests: [requests per day/second]
- Data: [data volume]

---

## Tech Stack

### Languages & Frameworks
- **Primary Language**: [e.g., JavaScript/Node.js]
- **Web Framework**: [e.g., Express, Django, Rails]
- **Frontend**: [e.g., React, Vue, Angular]
- **Build Tools**: [e.g., Webpack, Vite, esbuild]

### Database & Storage
- **Primary Database**: [e.g., PostgreSQL, MongoDB]
- **Cache Layer**: [e.g., Redis, Memcached]
- **File Storage**: [e.g., AWS S3, local filesystem]

### External Services
- **Authentication**: [e.g., Auth0, custom JWT]
- **Email**: [e.g., SendGrid, AWS SES]
- **Payments**: [e.g., Stripe, PayPal]
- **Analytics**: [e.g., Google Analytics, Mixpanel]
- **Monitoring**: [e.g., Sentry, DataDog]

### Infrastructure
- **Hosting**: [e.g., AWS, Heroku, self-hosted]
- **CI/CD**: [e.g., GitHub Actions, Jenkins]
- **Deployment**: [e.g., Docker, Kubernetes, direct deploy]

---

## Directory Structure

```
[project-root]/
├── [main-source-dir]/          # [Description]
│   ├── [subdirectory]/          # [What's here]
│   ├── [subdirectory]/          # [What's here]
│   └── [subdirectory]/          # [What's here]
├── [tests-dir]/                 # [Test organization]
├── [config-dir]/                # [Configuration files]
├── [public-or-static]/          # [Static assets]
└── [other-important-dirs]/      # [Purpose]
```

**Key Directories**:

### `[directory-1]/` - [Purpose]
- **Contents**: [What's inside]
- **Responsibility**: [What this directory handles]
- **Key Files**: [Important files to know]

### `[directory-2]/` - [Purpose]
- **Contents**: [What's inside]
- **Responsibility**: [What this directory handles]
- **Key Files**: [Important files to know]

### `[directory-3]/` - [Purpose]
- **Contents**: [What's inside]
- **Responsibility**: [What this directory handles]
- **Key Files**: [Important files to know]

---

## Entry Points

### Application Entry Points

**Main Server/Application**:
- **File**: `[path/to/main.js]`
- **What it does**: [Description]
- **Startup sequence**:
  1. [First thing that happens]
  2. [Second thing]
  3. [Third thing]
  4. [Finally...]

**Frontend Entry (if applicable)**:
- **File**: `[path/to/index.js]`
- **What it does**: [Description]
- **Initialization**: [How the frontend boots up]

**CLI Commands (if applicable)**:
- `[command-name]` → `[file-path]` - [What it does]
- `[command-name]` → `[file-path]` - [What it does]

### HTTP Routes/Endpoints

**Route Structure**:
```
[HTTP Method] [Route Pattern] → [Handler Location]

Examples:
GET    /api/users           → routes/users.js
POST   /api/users           → routes/users.js
GET    /api/products/:id    → routes/products.js
POST   /api/orders          → routes/orders.js
POST   /api/auth/login      → routes/auth.js
```

**Main Route Groups**:
- `/api/[resource]` → `[file-path]` - [Description]
- `/api/[resource]` → `[file-path]` - [Description]
- `/api/[resource]` → `[file-path]` - [Description]

---

## Core Architecture

### Architecture Pattern
**Style**: [e.g., MVC, Layered, Microservices, Hexagonal]

**Layer Structure**:
```
┌─────────────────────────────────┐
│         [Layer 1 Name]          │
│  ([Purpose of this layer])      │
│  Location: [directory]          │
└───────────────┬─────────────────┘
                │
┌───────────────▼─────────────────┐
│         [Layer 2 Name]          │
│  ([Purpose of this layer])      │
│  Location: [directory]          │
└───────────────┬─────────────────┘
                │
┌───────────────▼─────────────────┐
│         [Layer 3 Name]          │
│  ([Purpose of this layer])      │
│  Location: [directory]          │
└─────────────────────────────────┘
```

### Key Design Patterns
- **[Pattern Name]**: [Where it's used and why]
- **[Pattern Name]**: [Where it's used and why]
- **[Pattern Name]**: [Where it's used and why]

---

## Key Components

### Component Map

**[Component 1 Name]** (`[file-path]`)
- **Purpose**: [What this component does]
- **Responsibilities**:
  - [Responsibility 1]
  - [Responsibility 2]
- **Dependencies**: [What it depends on]
- **Used By**: [What uses this component]
- **Critical**: [Yes/No] - [Why or why not]

**[Component 2 Name]** (`[file-path]`)
- **Purpose**: [What this component does]
- **Responsibilities**:
  - [Responsibility 1]
  - [Responsibility 2]
- **Dependencies**: [What it depends on]
- **Used By**: [What uses this component]
- **Critical**: [Yes/No] - [Why or why not]

**[Component 3 Name]** (`[file-path]`)
- **Purpose**: [What this component does]
- **Responsibilities**:
  - [Responsibility 1]
  - [Responsibility 2]
- **Dependencies**: [What it depends on]
- **Used By**: [What uses this component]
- **Critical**: [Yes/No] - [Why or why not]

---

## Data Models

### Database Schema (High-Level)

**[Entity 1]** (`[model-file]`)
- **Fields**: [key fields]
- **Relationships**: [relationships to other entities]
- **Indexes**: [important indexes]

**[Entity 2]** (`[model-file]`)
- **Fields**: [key fields]
- **Relationships**: [relationships to other entities]
- **Indexes**: [important indexes]

**[Entity 3]** (`[model-file]`)
- **Fields**: [key fields]
- **Relationships**: [relationships to other entities]
- **Indexes**: [important indexes]

### Entity Relationships
```
[Entity1] ──────< [Entity2]
    │
    └──────< [Entity3]
                │
                └──────< [Entity4]
```

---

## Configuration

### Environment Variables
**Required**:
- `[VAR_NAME]`: [Purpose] (e.g., `DATABASE_URL`: PostgreSQL connection string)
- `[VAR_NAME]`: [Purpose]
- `[VAR_NAME]`: [Purpose]

**Optional**:
- `[VAR_NAME]`: [Purpose] (default: [value])
- `[VAR_NAME]`: [Purpose] (default: [value])

### Configuration Files
- `[config-file-1]`: [What it configures]
- `[config-file-2]`: [What it configures]
- `[config-file-3]`: [What it configures]

### Feature Flags
- `[FLAG_NAME]`: [What it controls] (default: [value])
- `[FLAG_NAME]`: [What it controls] (default: [value])

---

## Development Setup

### Prerequisites
- [Language/Runtime] version [X.Y.Z+]
- [Database] version [X.Y.Z+]
- [Other tools]

### First-Time Setup
```bash
# 1. [Step 1 description]
[command]

# 2. [Step 2 description]
[command]

# 3. [Step 3 description]
[command]

# 4. [Step 4 description]
[command]
```

### Common Commands
```bash
# Start development server
[command]

# Run tests
[command]

# Run linter
[command]

# Build for production
[command]

# Run database migrations
[command]
```

---

## Common Development Tasks

### Adding a New API Endpoint
1. [Step 1]
2. [Step 2]
3. [Step 3]
4. [Step 4]

**Example**: See `[example-file]` for reference

### Adding a New Database Model
1. [Step 1]
2. [Step 2]
3. [Step 3]

**Example**: See `[example-file]` for reference

### Running Tests
```bash
# All tests
[command]

# Specific test file
[command]

# Watch mode
[command]
```

### Debugging
- **Breakpoints**: [How to set breakpoints]
- **Logging**: [Where logs go, how to enable debug logs]
- **Database queries**: [How to see SQL/queries]

---

## Testing Strategy

### Test Organization
```
[test-directory]/
├── [test-type]/          # [What's tested here]
├── [test-type]/          # [What's tested here]
└── [helpers]/            # [Test utilities]
```

### Test Types
- **[Type 1]** (`[directory]`): [What's tested, coverage %]
- **[Type 2]** (`[directory]`): [What's tested, coverage %]
- **[Type 3]** (`[directory]`): [What's tested, coverage %]

### Test Utilities
- `[helper-file]`: [What it provides]
- `[helper-file]`: [What it provides]

---

## Deployment

### Environments
- **Development**: [How it's deployed/run]
- **Staging**: [How it's deployed/accessed]
- **Production**: [How it's deployed/accessed]

### Deployment Process
1. [Step 1]
2. [Step 2]
3. [Step 3]

### Rollback Process
[How to rollback if deployment fails]

---

## Conventions & Patterns

### Code Conventions
- **Naming**: [How things are named]
- **File Organization**: [How code is organized]
- **Imports**: [Import style/order]
- **Error Handling**: [How errors are handled]

### Common Patterns
- **[Pattern]**: [Description and where it's used]
- **[Pattern]**: [Description and where it's used]
- **[Pattern]**: [Description and where it's used]

---

## Gotchas & Important Notes

### ⚠️ Things to Watch Out For

**[Gotcha 1]**:
- **Issue**: [What the gotcha is]
- **Location**: [Where it occurs]
- **Impact**: [What happens if you hit this]
- **Workaround**: [How to avoid or fix]

**[Gotcha 2]**:
- **Issue**: [What the gotcha is]
- **Location**: [Where it occurs]
- **Impact**: [What happens if you hit this]
- **Workaround**: [How to avoid or fix]

### 🏚️ Legacy Patterns (Avoid in New Code)

**[Legacy Pattern 1]**:
- **What**: [Description]
- **Where**: [Location]
- **Modern Alternative**: [What to use instead]
- **Why**: [Why the new way is better]

### 📋 Technical Debt

**[Debt Item 1]**:
- **Issue**: [What needs improvement]
- **Priority**: [High/Medium/Low]
- **Effort**: [Estimated effort]

---

## Resources & Documentation

### Internal Documentation
- [Doc 1]: [Link or location]
- [Doc 2]: [Link or location]

### External Resources
- [Official docs]: [Link]
- [Tutorial]: [Link]
- [Community]: [Link]

### Key People
- **[Area]**: @[person] - [Contact info]
- **[Area]**: @[person] - [Contact info]

---

## Navigation Quick Reference

**Looking for...**
- How to add a feature → See "Common Development Tasks"
- Architecture overview → See "Core Architecture"
- Database models → See "Data Models"
- API endpoints → See "Entry Points > HTTP Routes"
- Configuration → See "Configuration"
- Tests → See "Testing Strategy"
- Deployment → See "Deployment"
- Setup instructions → See "Development Setup"

---

**Last Updated**: [Date]
**Next Review**: [Date]
