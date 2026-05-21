# [System Name] - Database Schema Design

**Database**: [PostgreSQL, MySQL, MongoDB, etc.]
**Version**: [Database version]
**Date**: [YYYY-MM-DD]
**Author**: [Your Name]

---

## Overview

**Purpose**: [What is this database for? What system does it support?]

**Scale**:
- Expected records: [e.g., "1M users, 10M posts, 100M comments"]
- Growth rate: [e.g., "10K new users/month, 100K posts/month"]
- Read/Write ratio: [e.g., "90% reads, 10% writes"]

**Key Requirements**:
- [Requirement 1: e.g., "Fast user profile lookups"]
- [Requirement 2: e.g., "Support full-text search on posts"]
- [Requirement 3: e.g., "ACID guarantees for payments"]

---

## Database Choice

**Technology**: [PostgreSQL 15]

**Why This Database?**:
- [Reason 1: e.g., "ACID guarantees for financial transactions"]
- [Reason 2: e.g., "Strong support for JSON data (JSONB)"]
- [Reason 3: e.g., "Team expertise"]
- [Reason 4: e.g., "Excellent full-text search capabilities"]

**Alternatives Considered**:
- [Alternative 1]: [Why rejected? e.g., "MongoDB - no ACID for payments"]
- [Alternative 2]: [Why rejected? e.g., "MySQL - weaker JSON support"]

---

## Schema Diagram

[Create an entity-relationship diagram - ASCII art is fine]

```
┌─────────────┐         ┌─────────────┐
│   users     │         │   posts     │
├─────────────┤         ├─────────────┤
│ id (PK)     │────<────│ user_id(FK) │
│ email       │         │ id (PK)     │
│ username    │         │ title       │
│ created_at  │         │ content     │
└─────────────┘         │ created_at  │
                        └─────────────┘
                              │
                              │ 1:M
                              ↓
                        ┌─────────────┐
                        │  comments   │
                        ├─────────────┤
                        │ id (PK)     │
                        │ post_id(FK) │
                        │ user_id(FK) │
                        │ content     │
                        │ created_at  │
                        └─────────────┘

[Many-to-many example]

┌─────────────┐         ┌─────────────┐         ┌─────────────┐
│   posts     │         │  post_tags  │         │    tags     │
├─────────────┤         ├─────────────┤         ├─────────────┤
│ id (PK)     │────<────│ post_id(FK) │────>────│ id (PK)     │
│ title       │         │ tag_id (FK) │         │ name        │
└─────────────┘         └─────────────┘         └─────────────┘
                        (junction table)
```

---

## Tables

### Table: users

**Purpose**: [Store user account information]

**Estimated Rows**: [1M initially, 10M in 2 years]

**Schema**:

| Column | Type | Constraints | Description | Example | Notes |
|--------|------|-------------|-------------|---------|-------|
| id | UUID | PRIMARY KEY | Unique user ID | 550e8400-e29b-41d4-a716-446655440000 | Auto-generated |
| email | VARCHAR(255) | UNIQUE, NOT NULL | User email address | user@example.com | Used for login |
| username | VARCHAR(50) | UNIQUE, NOT NULL | Display name | john_doe | 3-50 characters |
| password_hash | VARCHAR(255) | NOT NULL | Bcrypt password hash | $2a$10$... | Never log this |
| email_verified | BOOLEAN | NOT NULL, DEFAULT FALSE | Email verification status | true | Required for certain actions |
| status | VARCHAR(20) | NOT NULL, DEFAULT 'active' | Account status | active, suspended, deleted | Soft delete |
| role | VARCHAR(20) | NOT NULL, DEFAULT 'user' | User role | user, admin, moderator | For authorization |
| avatar_url | VARCHAR(500) | NULL | Profile picture URL | https://cdn.example.com/avatar.jpg | Optional |
| metadata | JSONB | DEFAULT '{}' | Custom user metadata | {"preferences": {"theme": "dark"}} | Flexible storage |
| last_login_at | TIMESTAMP | NULL | Last login timestamp | 2026-05-21 10:30:00 | For analytics |
| created_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Account creation time | 2026-05-21 10:30:00 | Immutable |
| updated_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Last update time | 2026-05-21 12:00:00 | Auto-updated |
| deleted_at | TIMESTAMP | NULL | Soft delete timestamp | NULL | For soft delete |

**Indexes**:
```sql
CREATE UNIQUE INDEX idx_users_email ON users(email) WHERE deleted_at IS NULL;
CREATE UNIQUE INDEX idx_users_username ON users(username) WHERE deleted_at IS NULL;
CREATE INDEX idx_users_status ON users(status);
CREATE INDEX idx_users_created_at ON users(created_at DESC);
CREATE INDEX idx_users_deleted_at ON users(deleted_at) WHERE deleted_at IS NOT NULL;
```

**Constraints**:
```sql
ALTER TABLE users ADD CONSTRAINT check_email_format
  CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');

ALTER TABLE users ADD CONSTRAINT check_username_length
  CHECK (LENGTH(username) >= 3 AND LENGTH(username) <= 50);

ALTER TABLE users ADD CONSTRAINT check_status_values
  CHECK (status IN ('active', 'suspended', 'deleted'));

ALTER TABLE users ADD CONSTRAINT check_role_values
  CHECK (role IN ('user', 'admin', 'moderator'));
```

**Triggers**:
```sql
-- Auto-update updated_at timestamp
CREATE TRIGGER update_users_updated_at
  BEFORE UPDATE ON users
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

---

### Table: posts

**Purpose**: [Store user-generated posts/articles]

**Estimated Rows**: [10M initially, 100M in 2 years]

**Schema**:

| Column | Type | Constraints | Description | Example |
|--------|------|-------------|-------------|---------|
| id | UUID | PRIMARY KEY | Unique post ID | uuid |
| user_id | UUID | FOREIGN KEY, NOT NULL | Author ID (references users.id) | uuid |
| title | VARCHAR(200) | NOT NULL | Post title | "My First Post" |
| slug | VARCHAR(200) | UNIQUE, NOT NULL | URL-friendly identifier | my-first-post |
| content | TEXT | NOT NULL | Post content (Markdown) | "# Hello\nThis is..." |
| excerpt | VARCHAR(500) | NULL | Short summary | "A brief intro..." |
| status | VARCHAR(20) | NOT NULL, DEFAULT 'draft' | Publication status | draft, published, archived |
| view_count | INTEGER | NOT NULL, DEFAULT 0 | Number of views | 1234 |
| like_count | INTEGER | NOT NULL, DEFAULT 0 | Number of likes | 56 |
| comment_count | INTEGER | NOT NULL, DEFAULT 0 | Number of comments | 12 |
| metadata | JSONB | DEFAULT '{}' | Custom metadata | {"featured": true} |
| published_at | TIMESTAMP | NULL | Publication timestamp | 2026-05-21 10:30:00 |
| created_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Creation time | 2026-05-21 09:00:00 |
| updated_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Last update time | 2026-05-21 11:00:00 |

**Indexes**:
```sql
CREATE INDEX idx_posts_user_id ON posts(user_id);
CREATE UNIQUE INDEX idx_posts_slug ON posts(slug);
CREATE INDEX idx_posts_status ON posts(status);
CREATE INDEX idx_posts_published_at ON posts(published_at DESC) WHERE status = 'published';
CREATE INDEX idx_posts_created_at ON posts(created_at DESC);

-- Full-text search index
CREATE INDEX idx_posts_fulltext ON posts USING GIN(to_tsvector('english', title || ' ' || content));

-- Composite index for common query
CREATE INDEX idx_posts_user_status ON posts(user_id, status);
```

**Foreign Keys**:
```sql
ALTER TABLE posts ADD CONSTRAINT fk_posts_user_id
  FOREIGN KEY (user_id) REFERENCES users(id)
  ON DELETE CASCADE;
```

**Constraints**:
```sql
ALTER TABLE posts ADD CONSTRAINT check_title_length
  CHECK (LENGTH(title) >= 1 AND LENGTH(title) <= 200);

ALTER TABLE posts ADD CONSTRAINT check_status_values
  CHECK (status IN ('draft', 'published', 'archived'));

ALTER TABLE posts ADD CONSTRAINT check_published_at_logic
  CHECK ((status = 'published' AND published_at IS NOT NULL) OR (status != 'published'));
```

---

### Table: comments

**Purpose**: [Store comments on posts]

**Estimated Rows**: [100M initially, 1B in 2 years]

**Schema**:

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique comment ID |
| post_id | UUID | FOREIGN KEY, NOT NULL | Post being commented on |
| user_id | UUID | FOREIGN KEY, NOT NULL | Comment author |
| parent_id | UUID | FOREIGN KEY, NULL | Parent comment (for threading) |
| content | TEXT | NOT NULL | Comment text |
| like_count | INTEGER | NOT NULL, DEFAULT 0 | Number of likes |
| is_edited | BOOLEAN | NOT NULL, DEFAULT FALSE | Was comment edited? |
| is_deleted | BOOLEAN | NOT NULL, DEFAULT FALSE | Soft delete flag |
| created_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Creation time |
| updated_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Last update time |

**Indexes**:
```sql
CREATE INDEX idx_comments_post_id ON comments(post_id, created_at DESC);
CREATE INDEX idx_comments_user_id ON comments(user_id);
CREATE INDEX idx_comments_parent_id ON comments(parent_id) WHERE parent_id IS NOT NULL;
CREATE INDEX idx_comments_created_at ON comments(created_at DESC);
```

**Foreign Keys**:
```sql
ALTER TABLE comments ADD CONSTRAINT fk_comments_post_id
  FOREIGN KEY (post_id) REFERENCES posts(id)
  ON DELETE CASCADE;

ALTER TABLE comments ADD CONSTRAINT fk_comments_user_id
  FOREIGN KEY (user_id) REFERENCES users(id)
  ON DELETE CASCADE;

ALTER TABLE comments ADD CONSTRAINT fk_comments_parent_id
  FOREIGN KEY (parent_id) REFERENCES comments(id)
  ON DELETE CASCADE;
```

---

### Table: tags

**Purpose**: [Store post tags for categorization]

**Estimated Rows**: [10K initially, 100K in 2 years]

**Schema**:

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique tag ID |
| name | VARCHAR(50) | UNIQUE, NOT NULL | Tag name |
| slug | VARCHAR(50) | UNIQUE, NOT NULL | URL-friendly identifier |
| description | VARCHAR(500) | NULL | Tag description |
| post_count | INTEGER | NOT NULL, DEFAULT 0 | Number of posts with this tag |
| created_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Creation time |

**Indexes**:
```sql
CREATE UNIQUE INDEX idx_tags_name ON tags(name);
CREATE UNIQUE INDEX idx_tags_slug ON tags(slug);
CREATE INDEX idx_tags_post_count ON tags(post_count DESC);
```

---

### Table: post_tags (Junction Table)

**Purpose**: [Many-to-many relationship between posts and tags]

**Estimated Rows**: [50M initially, 500M in 2 years]

**Schema**:

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| post_id | UUID | FOREIGN KEY, NOT NULL | Post ID |
| tag_id | UUID | FOREIGN KEY, NOT NULL | Tag ID |
| created_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | When tag was added |

**Primary Key**: Composite (post_id, tag_id)

**Indexes**:
```sql
CREATE INDEX idx_post_tags_post_id ON post_tags(post_id);
CREATE INDEX idx_post_tags_tag_id ON post_tags(tag_id);
```

**Foreign Keys**:
```sql
ALTER TABLE post_tags ADD CONSTRAINT fk_post_tags_post_id
  FOREIGN KEY (post_id) REFERENCES posts(id)
  ON DELETE CASCADE;

ALTER TABLE post_tags ADD CONSTRAINT fk_post_tags_tag_id
  FOREIGN KEY (tag_id) REFERENCES tags(id)
  ON DELETE CASCADE;

ALTER TABLE post_tags ADD CONSTRAINT pk_post_tags
  PRIMARY KEY (post_id, tag_id);
```

---

## Relationships

### One-to-Many

**users → posts** (1:M)
- One user can create many posts
- Each post belongs to one user
- ON DELETE CASCADE: Deleting user deletes their posts

**posts → comments** (1:M)
- One post can have many comments
- Each comment belongs to one post
- ON DELETE CASCADE: Deleting post deletes its comments

**comments → comments** (1:M, self-referencing)
- One comment can have many replies
- Each reply has one parent comment (or NULL for top-level)
- ON DELETE CASCADE: Deleting parent deletes child comments

### Many-to-Many

**posts ←→ tags** (M:M via post_tags)
- One post can have many tags
- One tag can be on many posts
- Junction table: post_tags

---

## Data Types & Storage

### UUID vs Integer IDs

**Choice**: UUID

**Reasoning**:
- Globally unique (no coordination needed)
- No information leakage (can't guess IDs)
- Easier distributed system scaling
- Prevents enumeration attacks

**Trade-off**: Slightly larger storage (16 bytes vs 4-8 bytes)

### JSONB for Flexible Data

**Use Cases**:
- User metadata (preferences, settings)
- Post metadata (featured, pinned, custom fields)
- Event data (analytics, audit logs)

**Why JSONB over JSON**:
- Faster queries (binary format)
- Indexable (GIN indexes)
- Supports operators for querying nested data

**Example Queries**:
```sql
-- Query JSONB field
SELECT * FROM users WHERE metadata->>'theme' = 'dark';

-- Index JSONB field
CREATE INDEX idx_users_metadata_theme ON users((metadata->>'theme'));
```

### Text vs VARCHAR

**Choice**: TEXT for long content (posts, comments)

**Reasoning**:
- No length limit
- No performance penalty in PostgreSQL
- Simpler schema

**Use VARCHAR**: For fields with known max length (email, username, status)

---

## Indexes Strategy

### Primary Indexes
- All tables have PRIMARY KEY (usually UUID)
- Automatically creates unique index

### Foreign Key Indexes
- Index all foreign keys for JOIN performance
- Example: `idx_posts_user_id`

### Query Indexes
- Index columns used in WHERE clauses
- Index columns used in ORDER BY
- Example: `idx_posts_status`, `idx_posts_created_at`

### Composite Indexes
- For queries with multiple conditions
- Example: `idx_posts_user_status` for `WHERE user_id = ? AND status = ?`

### Full-Text Search Indexes
- GIN indexes for full-text search
- Example: `idx_posts_fulltext`

### Partial Indexes
- Index only relevant rows
- Example: `WHERE deleted_at IS NULL` (exclude soft-deleted)

**Index Size Consideration**:
- Indexes speed up reads but slow down writes
- Each index adds storage overhead
- Monitor index usage and remove unused indexes

---

## Partitioning Strategy

[For very large tables]

### Table: posts (100M+ rows)

**Partition By**: created_at (monthly partitions)

**Why**: Most queries filter by recent dates

**Implementation**:
```sql
CREATE TABLE posts (
  ...
) PARTITION BY RANGE (created_at);

CREATE TABLE posts_2026_05 PARTITION OF posts
  FOR VALUES FROM ('2026-05-01') TO ('2026-06-01');

CREATE TABLE posts_2026_06 PARTITION OF posts
  FOR VALUES FROM ('2026-06-01') TO ('2026-07-01');

-- Continue for each month
```

**Benefits**:
- Faster queries (scan fewer rows)
- Easier archival (drop old partitions)
- Better vacuum/analyze performance

---

## Data Retention & Archival

### Active Data
- Users: Indefinite (until deleted)
- Posts: Indefinite (until deleted)
- Comments: Indefinite (until deleted)

### Soft Delete
- Users: 30 days before hard delete
- Posts: Never hard delete (keep for SEO)
- Comments: Never hard delete (keep thread integrity)

### Audit Logs
- Retention: 1 year (compliance)
- Archive to S3 after 90 days
- Separate audit_logs table

### Analytics Data
- Retention: 2 years
- Aggregate to daily/monthly summaries after 90 days
- Delete raw events after aggregation

---

## Migration Strategy

### Phase 1: Add New Schema (Week 1)
- Create new tables/columns
- Backward compatible (nullable columns)
- Deploy application (reads from old schema)

### Phase 2: Dual Writes (Week 2)
- Application writes to both old and new schemas
- Monitor for errors
- Validate data consistency

### Phase 3: Backfill (Week 3)
- Background job populates new schema from old data
- Verify data integrity
- Handle conflicts

### Phase 4: Migrate Reads (Week 4)
- Application reads from new schema
- Keep writing to both schemas (for rollback)
- Monitor performance

### Phase 5: Cleanup (Week 5+)
- Stop writing to old schema
- Drop old tables/columns after 2 weeks
- Update documentation

### Migration Tools
- **PostgreSQL**: Alembic, Flyway, Liquibase
- **MySQL**: Alembic, Flyway, Liquibase
- **MongoDB**: Native migration scripts

### Migration Best Practices
- All migrations must be reversible
- Test migrations on staging first
- Run migrations during low-traffic windows
- Monitor for performance impact
- Have rollback plan ready

---

## Performance Optimization

### Query Optimization

**Slow Query Log**: Enable and monitor queries > 100ms

**EXPLAIN ANALYZE**: Analyze query execution plans

**Common Optimizations**:
- Add indexes for frequent WHERE/JOIN conditions
- Use LIMIT for large result sets
- Avoid SELECT * (fetch only needed columns)
- Use pagination for large datasets
- Cache frequently accessed data

### Connection Pooling

**Tool**: PgBouncer (PostgreSQL), ProxySQL (MySQL)

**Configuration**:
- Max connections: 100 (per application instance)
- Idle timeout: 60 seconds
- Pool mode: Transaction (not session)

### Caching Strategy

**Application Cache** (Redis):
- User profiles: 1-hour TTL
- Post content: 5-minute TTL
- Tag lists: 15-minute TTL

**Database Query Cache**:
- PostgreSQL: Limited (shared_buffers)
- MySQL: Query cache (deprecated in 8.0)

### Read Replicas

**When**: When read load > 70% of primary capacity

**Strategy**:
- Route reads to replicas
- Route writes to primary
- Monitor replication lag (should be < 1 second)

---

## Backup & Recovery

### Backup Strategy

**Full Backup**: Daily at 2 AM UTC

**Incremental Backup**: Every 6 hours

**Point-in-Time Recovery**: WAL archiving (PostgreSQL) or Binary logs (MySQL)

**Retention**: 30 days

**Storage**: S3 with cross-region replication

### Recovery Procedures

**Recovery Time Objective (RTO)**: 1 hour

**Recovery Point Objective (RPO)**: 15 minutes

**Disaster Recovery**:
1. Restore latest full backup
2. Replay incremental backups
3. Replay WAL/binary logs to desired point
4. Verify data integrity
5. Update DNS to new primary

### Testing

**Backup Testing**: Monthly restore to staging

**Disaster Recovery Drill**: Quarterly full recovery test

---

## Security

### Encryption

**At Rest**: Database encryption enabled (AES-256)

**In Transit**: TLS 1.3 for all connections

**Column-Level Encryption**: For sensitive fields (SSN, credit cards)

### Access Control

**Principle of Least Privilege**:
- Application uses dedicated DB user
- Read-only user for analytics
- Admin user only for migrations

**Row-Level Security** (PostgreSQL):
```sql
ALTER TABLE posts ENABLE ROW LEVEL SECURITY;

CREATE POLICY user_posts ON posts
  FOR ALL
  TO app_user
  USING (user_id = current_setting('app.current_user_id')::uuid);
```

### Sensitive Data

**Never Store**:
- Plain-text passwords (use bcrypt)
- Credit card numbers (use tokenization)
- SSN without encryption

**Redact from Logs**:
- Passwords
- Auth tokens
- Credit card numbers
- Personal identifiable information (PII)

### Audit Logging

**What to Log**:
- All schema changes
- All permission changes
- All admin actions
- Failed login attempts

**Table**: audit_logs

---

## Monitoring

### Key Metrics

**Database Performance**:
- Query latency (p50, p95, p99)
- Slow query count
- Connection pool usage
- Cache hit rate
- Replication lag

**Resource Utilization**:
- CPU usage
- Memory usage
- Disk I/O
- Disk space

**Alerts**:
- Query latency > 100ms
- Connection pool > 80%
- Disk space > 80%
- Replication lag > 5 seconds

### Tools

**Monitoring**: DataDog, New Relic, CloudWatch

**Query Analysis**: pg_stat_statements (PostgreSQL), Performance Schema (MySQL)

**Visualization**: Grafana dashboards

---

## Schema Versioning

**Current Version**: 1.0

**Version History**:

| Version | Date | Changes | Migration Script |
|---------|------|---------|------------------|
| 1.0 | 2026-05-21 | Initial schema | migrations/001_initial.sql |

**Future Changes**:
- Add version table to track applied migrations
- Use migration tool (Alembic, Flyway)
- All changes go through migration scripts

---

## References

- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Database Design Best Practices](link)
- [Indexing Strategies](link)
- [Scaling Databases](link)
