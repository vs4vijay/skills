# Design Document Examples

This file contains real-world examples of design documents created using the Blueprint skill. These examples demonstrate how to apply the design framework to different types of features and systems.

---

## Example 1: REST API for Task Management

### Scenario
User wants to build a simple task management API with CRUD operations.

### Design Document

# Task Management API - Technical Design

## 1. Overview & Context

**One-Liner**: REST API for managing tasks with support for creating, updating, completing, and deleting tasks.

**Problem Statement**: Users need a programmatic way to manage their to-do lists and integrate task management into their applications.

**Goals**:
- Simple REST API with CRUD operations
- Authentication and authorization
- Fast response times (< 100ms p95)
- Support for task priorities and due dates

**Non-Goals**:
- Real-time collaboration (future)
- File attachments (future)
- Recurring tasks (future)

## 2. System Architecture

```
┌──────────┐       ┌─────────────┐       ┌──────────────┐
│  Client  │──────>│ API Gateway │──────>│   Task API   │
└──────────┘       │  - Auth     │       │   (Node.js)  │
   HTTPS           │  - Rate Lim │       └──────┬───────┘
                   └─────────────┘              │
                                                ↓
                                        ┌───────────────┐
                                        │  PostgreSQL   │
                                        │  - tasks      │
                                        │  - users      │
                                        └───────────────┘
```

**Components**:
- **API Gateway**: Authentication, rate limiting, routing
- **Task API**: Business logic, CRUD operations
- **PostgreSQL**: Data persistence

## 3. API Design

### POST /api/v1/tasks

Create a new task.

**Request**:
```json
{
  "title": "Review pull request",
  "description": "Review PR #123",
  "priority": "high",
  "due_date": "2026-05-25T17:00:00Z"
}
```

**Response** (201 Created):
```json
{
  "id": "task_abc123",
  "title": "Review pull request",
  "status": "todo",
  "priority": "high",
  "due_date": "2026-05-25T17:00:00Z",
  "created_at": "2026-05-21T10:30:00Z"
}
```

### GET /api/v1/tasks

List all tasks with filtering and sorting.

**Query Parameters**:
- `status`: Filter by status (todo, in_progress, done)
- `priority`: Filter by priority (low, medium, high)
- `sort`: Sort field and direction (due_date:asc, created_at:desc)

## 4. Database Schema

### Table: tasks

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique task ID |
| user_id | UUID | FOREIGN KEY, NOT NULL | Task owner |
| title | VARCHAR(200) | NOT NULL | Task title |
| description | TEXT | NULL | Task description |
| status | VARCHAR(20) | NOT NULL, DEFAULT 'todo' | todo, in_progress, done |
| priority | VARCHAR(10) | NOT NULL, DEFAULT 'medium' | low, medium, high |
| due_date | TIMESTAMP | NULL | Due date |
| completed_at | TIMESTAMP | NULL | Completion timestamp |
| created_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Creation time |
| updated_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Last update |

**Indexes**:
```sql
CREATE INDEX idx_tasks_user_id ON tasks(user_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_tasks_user_status ON tasks(user_id, status);
```

## 5. Security Considerations

**Authentication**: JWT tokens with 1-hour expiration

**Authorization**: Users can only access their own tasks

**Rate Limiting**: 100 requests/minute per user

**Input Validation**:
- Title: 1-200 characters
- Priority: Must be low, medium, or high
- Status: Must be todo, in_progress, or done

## 6. Performance & Scaling

**Performance Targets**:
- API latency p95: < 100ms
- Database queries: < 50ms
- Support 1000 users, 10K tasks

**Caching**:
- User data: Redis, 1-hour TTL
- Task lists: 5-minute TTL

**Scaling**:
- Horizontal scaling for API (Kubernetes)
- Vertical scaling for database initially

---

## Example 2: Real-Time Notification System

### Scenario
User wants to build a notification system that delivers notifications via email, SMS, and push notifications.

### Design Document (Abbreviated)

# Notification System - Technical Design

## 1. Overview & Context

**One-Liner**: Multi-channel notification system supporting email, SMS, and push notifications with delivery tracking.

**Problem Statement**: Users need to be notified of important events across multiple channels with guaranteed delivery.

**Goals**:
- Support email, SMS, push notifications
- Delivery rate > 99%
- Track delivery status and failures
- Handle 10K notifications/hour

## 2. System Architecture

```
┌────────────┐     ┌─────────────────┐     ┌──────────────┐
│   Events   │────>│  Notification   │────>│ SQS Queue    │
│  (Webhook) │     │    Service      │     │              │
└────────────┘     └─────────────────┘     └──────┬───────┘
                                                   │
                                                   ↓
                                          ┌────────────────┐
                                          │    Workers     │
                                          │  - Email       │
                                          │  - SMS         │
                                          │  - Push        │
                                          └────┬───────────┘
                                               │
                                               ↓
                                      ┌────────────────────┐
                                      │  External Services │
                                      │  - SendGrid (Email)│
                                      │  - Twilio (SMS)    │
                                      │  - FCM (Push)      │
                                      └────────────────────┘
```

**Why Queue-Based**:
- Decouples notification creation from delivery
- Handles traffic spikes
- Retries for failed deliveries
- Scales workers independently

## 3. Database Schema

### Table: notifications

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Notification ID |
| user_id | UUID | FOREIGN KEY, NOT NULL | Recipient |
| type | VARCHAR(50) | NOT NULL | email, sms, push |
| template_id | VARCHAR(100) | NOT NULL | Template identifier |
| status | VARCHAR(20) | NOT NULL | pending, sent, failed |
| payload | JSONB | NOT NULL | Template variables |
| sent_at | TIMESTAMP | NULL | Delivery timestamp |
| failed_reason | TEXT | NULL | Failure reason |
| retry_count | INTEGER | NOT NULL, DEFAULT 0 | Retry attempts |
| created_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Creation time |

## 4. Error Handling & Retry Logic

**Retry Strategy**:
- Max 5 retries with exponential backoff (1s, 2s, 4s, 8s, 16s)
- Retry on: Network errors, rate limits, temporary failures
- No retry on: Invalid recipient, invalid template

**Dead Letter Queue**:
- Move to DLQ after 5 failed retries
- Manual inspection and reprocessing

## 5. Monitoring & Observability

**Key Metrics**:
- Delivery rate by channel (target: >99%)
- Latency from creation to delivery (target: <30s)
- Retry rate
- DLQ depth

**Alerts**:
- Delivery rate < 95% for 10 minutes
- DLQ depth > 100
- External service down

---

## Example 3: File Upload Service

### Scenario
User wants to build a file upload service that handles large files (up to 1GB) with virus scanning.

### Design Document (Abbreviated)

# File Upload Service - Technical Design

## 1. Overview & Context

**One-Liner**: Secure file upload service with support for large files (up to 1GB), virus scanning, and CDN delivery.

**Problem Statement**: Users need to upload files securely, scan for malware, and serve files quickly via CDN.

**Goals**:
- Support files up to 1GB
- Virus scan all uploads
- Serve files via CDN for fast delivery
- Track upload/download metrics

## 2. System Architecture

```
┌──────────┐     ┌─────────────────┐     ┌──────────────┐
│  Client  │────>│   Upload API    │────>│  S3 Bucket   │
└──────────┘     │  - Presigned    │     │  (Raw files) │
   HTTPS         │    URLs         │     └──────┬───────┘
                 └─────────────────┘            │
                                                 ↓
                                        ┌────────────────┐
                                        │  Lambda/Worker │
                                        │  - Virus Scan  │
                                        │  - Metadata    │
                                        └────┬───────────┘
                                             │
                                             ↓
                                    ┌────────────────────┐
                                    │  S3 Bucket (Clean) │
                                    │  + CloudFront CDN  │
                                    └────────────────────┘
```

**Flow**:
1. Client requests upload URL from API
2. API generates presigned S3 URL (valid for 15 minutes)
3. Client uploads directly to S3 (bypasses server)
4. S3 event triggers Lambda for virus scanning
5. If clean: Move to public bucket, generate CDN URL
6. If infected: Delete file, notify user

## 3. API Design

### POST /api/v1/uploads/presigned-url

Get a presigned URL for direct S3 upload.

**Request**:
```json
{
  "filename": "document.pdf",
  "content_type": "application/pdf",
  "size": 1048576
}
```

**Response**:
```json
{
  "upload_id": "upl_abc123",
  "presigned_url": "https://s3.amazonaws.com/bucket/...",
  "expires_at": "2026-05-21T11:00:00Z"
}
```

### GET /api/v1/uploads/{upload_id}

Check upload status.

**Response**:
```json
{
  "id": "upl_abc123",
  "filename": "document.pdf",
  "status": "scanned",
  "url": "https://cdn.example.com/files/...",
  "size": 1048576,
  "created_at": "2026-05-21T10:30:00Z"
}
```

## 4. Security Considerations

**Virus Scanning**: ClamAV or third-party service (VirusTotal)

**File Type Validation**:
- Check file extension and MIME type
- Reject executable files (.exe, .bat, .sh)

**Access Control**:
- Private files: Require authentication for download
- Public files: CDN-served with cache headers

**File Size Limits**:
- Max file size: 1GB
- Reject oversized uploads

## 5. Performance & Scaling

**S3 Direct Upload**: Bypasses server for large file uploads

**CDN**: CloudFront for fast file delivery worldwide

**Virus Scanning**:
- Async processing (doesn't block upload)
- Lambda for on-demand scaling
- Typically completes in 5-30 seconds

**Cost Optimization**:
- S3 Intelligent-Tiering for automatic cost savings
- Delete infected files immediately
- Lifecycle policy: Delete incomplete uploads after 1 day

---

## Example 4: Authentication System

### Scenario
User wants to add social authentication (Google, GitHub) to their application alongside traditional email/password auth.

### Design Document (Abbreviated)

# Authentication System - Technical Design

## 1. Overview & Context

**One-Liner**: Multi-provider authentication supporting email/password, Google OAuth, and GitHub OAuth with account linking.

**Goals**:
- Support email/password authentication
- Add Google and GitHub OAuth
- Allow users to link multiple auth methods to one account
- Secure token management (JWT)

## 2. System Architecture

```
┌──────────┐     ┌─────────────────┐     ┌──────────────┐
│  Client  │────>│   Auth Service  │────>│  PostgreSQL  │
└──────────┘     │  - Login        │     │  - users     │
   HTTPS         │  - Register     │     │  - auth_ids  │
                 │  - OAuth        │     └──────────────┘
                 └────┬────────────┘
                      │
                      ↓
                 ┌─────────────────┐
                 │ OAuth Providers │
                 │  - Google       │
                 │  - GitHub       │
                 └─────────────────┘
```

## 3. Database Schema

### Table: users

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | User ID |
| email | VARCHAR(255) | UNIQUE, NOT NULL | Primary email |
| username | VARCHAR(50) | UNIQUE, NOT NULL | Display name |
| password_hash | VARCHAR(255) | NULL | Bcrypt hash (NULL for OAuth-only) |
| created_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Account creation |

### Table: auth_providers

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Auth provider ID |
| user_id | UUID | FOREIGN KEY, NOT NULL | User ID |
| provider | VARCHAR(20) | NOT NULL | google, github, email |
| provider_user_id | VARCHAR(255) | NULL | ID from provider |
| access_token | TEXT | NULL | OAuth access token (encrypted) |
| refresh_token | TEXT | NULL | OAuth refresh token (encrypted) |
| created_at | TIMESTAMP | NOT NULL, DEFAULT NOW() | Link timestamp |

**Unique Constraint**: (provider, provider_user_id)

## 4. API Design

### POST /api/v1/auth/login

Email/password login.

**Request**:
```json
{
  "email": "user@example.com",
  "password": "securepassword123"
}
```

**Response**:
```json
{
  "access_token": "eyJhbGc...",
  "refresh_token": "dGhpcyBpc...",
  "expires_at": "2026-05-21T11:30:00Z"
}
```

### GET /api/v1/auth/oauth/google

Initiate Google OAuth flow.

**Response**: Redirect to Google authorization URL

### GET /api/v1/auth/oauth/google/callback

Handle OAuth callback.

**Query Parameters**: `code`, `state`

**Response**: Redirect to app with tokens

## 5. Security Considerations

**Password Storage**: Bcrypt with 12 rounds

**JWT Tokens**:
- Access token: 1-hour expiration
- Refresh token: 30-day expiration
- Signed with RS256 (asymmetric keys)

**OAuth Security**:
- PKCE for authorization code flow
- State parameter to prevent CSRF
- Validate redirect URIs

**Account Linking**:
- Require re-authentication before linking
- Prevent takeover via email verification

---

## Example 5: Data Analytics Pipeline

### Scenario
User wants to build a data pipeline that ingests events, processes them, and generates analytics.

### Design Document (Abbreviated)

# Analytics Pipeline - Technical Design

## 1. Overview & Context

**One-Liner**: Real-time analytics pipeline that ingests user events, processes them, and generates insights.

**Goals**:
- Ingest 100K events/hour
- Process events in near real-time (< 1 minute latency)
- Generate hourly, daily, and weekly analytics
- Support custom event properties

## 2. System Architecture

```
┌──────────┐     ┌──────────────┐     ┌───────────────┐
│  Client  │────>│ Ingestion API│────>│  Kinesis      │
└──────────┘     └──────────────┘     │  Data Stream  │
                                       └───────┬───────┘
                                               │
                                               ↓
                                      ┌────────────────┐
                                      │  Lambda        │
                                      │  - Validate    │
                                      │  - Enrich      │
                                      │  - Transform   │
                                      └────┬───────────┘
                                           │
                                           ↓
                                  ┌────────────────────┐
                                  │  S3 (Raw Events)   │
                                  │  + Athena (Queries)│
                                  └────────────────────┘
                                           │
                                           ↓
                                  ┌────────────────────┐
                                  │  Spark Job         │
                                  │  - Aggregate       │
                                  │  - Compute Metrics │
                                  └────┬───────────────┘
                                       │
                                       ↓
                                  ┌────────────────────┐
                                  │  PostgreSQL        │
                                  │  (Analytics Tables)│
                                  └────────────────────┘
```

## 3. Event Schema

### Event Structure

```json
{
  "event_id": "evt_abc123",
  "event_name": "page_view",
  "user_id": "user_xyz",
  "timestamp": "2026-05-21T10:30:00Z",
  "properties": {
    "page": "/dashboard",
    "referrer": "/login",
    "device": "mobile"
  },
  "session_id": "sess_789"
}
```

## 4. Database Schema

### Table: analytics_hourly

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| date_hour | TIMESTAMP | PRIMARY KEY | Hour bucket |
| event_name | VARCHAR(100) | PRIMARY KEY | Event type |
| count | BIGINT | NOT NULL | Event count |
| unique_users | BIGINT | NOT NULL | Unique user count |
| properties | JSONB | NOT NULL | Aggregated properties |

## 5. Performance & Scaling

**Ingestion**:
- Kinesis: Auto-scales to handle traffic spikes
- Batch writes to S3 every 5 minutes

**Processing**:
- Lambda: Processes events in parallel
- Spark: Hourly batch job for aggregations

**Querying**:
- Athena: Query raw events in S3
- PostgreSQL: Serve pre-computed analytics

---

## Common Patterns Across Examples

### Pattern 1: Queue-Based Architecture
**When to Use**: Async processing, traffic spikes, decoupling
**Examples**: Notification system, Analytics pipeline

### Pattern 2: Direct Upload to S3
**When to Use**: Large file uploads (> 10MB)
**Examples**: File upload service

### Pattern 3: Multi-Table Auth
**When to Use**: Multiple authentication providers
**Examples**: Authentication system

### Pattern 4: Presigned URLs
**When to Use**: Client-side uploads/downloads
**Examples**: File upload, CDN delivery

### Pattern 5: Event-Driven Processing
**When to Use**: Real-time processing, Lambda triggers
**Examples**: File scanning, Analytics ingestion

---

## Tips for Writing Design Docs

1. **Start Simple**: Begin with overview and architecture
2. **Use Diagrams**: ASCII diagrams clarify architecture
3. **Be Specific**: Include actual schemas, endpoints, error codes
4. **Explain Trade-offs**: Document why you chose X over Y
5. **Consider Scale**: Think about 10x, 100x current load
6. **Security First**: Address auth, encryption, validation
7. **Plan for Failure**: Error handling, retries, circuit breakers
8. **Monitor Everything**: Define metrics and alerts upfront

---

## Resources

- [AWS Architecture Center](https://aws.amazon.com/architecture/)
- [Google Cloud Architecture Framework](https://cloud.google.com/architecture/framework)
- [System Design Primer](https://github.com/donnemartin/system-design-primer)
- [High Scalability Blog](http://highscalability.com/)
