# [API Name] - API Contract

**Version**: 1.0
**Base URL**: `https://api.example.com`
**Protocol**: HTTPS only
**Date**: [YYYY-MM-DD]

---

## Overview

**Purpose**: [What does this API do? What problem does it solve?]

**Target Audience**: [Who will use this API? Internal services? External partners? Public?]

**Key Features**:
- [Feature 1]
- [Feature 2]
- [Feature 3]

---

## Authentication

### Method
[Describe authentication method: API Key, OAuth 2.0, JWT, etc.]

### API Key Authentication
```
Authorization: Bearer YOUR_API_KEY
```

**How to Get API Key**: [Describe process]

**Key Rotation**: [How often? How to rotate?]

### OAuth 2.0 (if applicable)
**Authorization Endpoint**: `https://auth.example.com/oauth/authorize`

**Token Endpoint**: `https://auth.example.com/oauth/token`

**Scopes**:
- `read`: Read-only access
- `write`: Create and update resources
- `delete`: Delete resources
- `admin`: Full administrative access

**Example Flow**:
```
1. Redirect user to authorization endpoint
2. User grants permission
3. Exchange authorization code for access token
4. Use access token in API requests
```

---

## Rate Limiting

**Rate Limits**:
- Standard tier: 100 requests/minute
- Premium tier: 1000 requests/minute
- Enterprise tier: Custom limits

**Rate Limit Headers**:
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1620000000
```

**Rate Limit Exceeded Response** (429):
```json
{
  "error": {
    "code": "rate_limit_exceeded",
    "message": "Rate limit exceeded. Try again in 30 seconds."
  }
}
```

---

## Common Request Headers

| Header | Required | Description | Example |
|--------|----------|-------------|---------|
| Authorization | Yes | Authentication token | Bearer abc123... |
| Content-Type | Yes (for POST/PUT) | Request body format | application/json |
| Accept | No | Response format | application/json |
| Idempotency-Key | Recommended | Prevents duplicate operations | uuid-v4 |
| X-Request-ID | No | Track request across systems | uuid-v4 |

---

## Common Response Headers

| Header | Description | Example |
|--------|-------------|---------|
| Content-Type | Response format | application/json |
| X-Request-ID | Request identifier | abc-123-def-456 |
| X-RateLimit-* | Rate limit information | See Rate Limiting section |

---

## Error Handling

### Error Response Format

All errors follow this structure:

```json
{
  "error": {
    "code": "error_code_here",
    "message": "Human-readable error message",
    "param": "field_that_caused_error",
    "request_id": "abc-123-def-456"
  }
}
```

### HTTP Status Codes

| Status | Meaning | When to Use |
|--------|---------|-------------|
| 200 | OK | Successful GET, PUT, PATCH, DELETE |
| 201 | Created | Successful POST (resource created) |
| 204 | No Content | Successful DELETE (no body returned) |
| 400 | Bad Request | Invalid input, validation error |
| 401 | Unauthorized | Missing or invalid authentication |
| 403 | Forbidden | Valid auth but insufficient permissions |
| 404 | Not Found | Resource doesn't exist |
| 409 | Conflict | Duplicate resource, version conflict |
| 429 | Too Many Requests | Rate limit exceeded |
| 500 | Internal Server Error | Server-side error |
| 503 | Service Unavailable | Temporary service outage |

### Common Error Codes

| Code | HTTP Status | Description |
|------|-------------|-------------|
| `invalid_request` | 400 | Malformed request |
| `validation_error` | 400 | Input validation failed |
| `unauthorized` | 401 | Missing or invalid auth token |
| `forbidden` | 403 | Insufficient permissions |
| `not_found` | 404 | Resource not found |
| `duplicate_resource` | 409 | Resource already exists |
| `rate_limit_exceeded` | 429 | Too many requests |
| `internal_error` | 500 | Server error |
| `service_unavailable` | 503 | Service temporarily down |

---

## API Endpoints

### Resource: [Resource Name] (e.g., Users, Posts, Orders)

---

#### Create [Resource]

**POST** `/api/v1/[resource]`

**Description**: [What does this endpoint do?]

**Authentication**: Required

**Request Body**:
```json
{
  "field1": "value",
  "field2": 123,
  "field3": {
    "nested": "object"
  },
  "field4": ["array", "of", "values"]
}
```

**Request Parameters**:

| Field | Type | Required | Description | Constraints |
|-------|------|----------|-------------|-------------|
| field1 | string | Yes | [Description] | 1-100 characters |
| field2 | integer | Yes | [Description] | > 0 |
| field3 | object | No | [Description] | - |
| field4 | array | No | [Description] | Max 10 items |

**Success Response** (201 Created):
```json
{
  "id": "res_abc123",
  "field1": "value",
  "field2": 123,
  "status": "active",
  "created_at": "2026-05-21T10:30:00Z",
  "updated_at": "2026-05-21T10:30:00Z"
}
```

**Error Response** (400 Bad Request):
```json
{
  "error": {
    "code": "validation_error",
    "message": "Field1 must be between 1 and 100 characters",
    "param": "field1"
  }
}
```

**Example Request**:
```bash
curl -X POST https://api.example.com/api/v1/resource \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "field1": "example",
    "field2": 42
  }'
```

---

#### Get [Resource]

**GET** `/api/v1/[resource]/{id}`

**Description**: [What does this endpoint do?]

**Authentication**: Required

**Path Parameters**:
- `id` (string, required): Unique resource identifier

**Success Response** (200 OK):
```json
{
  "id": "res_abc123",
  "field1": "value",
  "field2": 123,
  "status": "active",
  "created_at": "2026-05-21T10:30:00Z",
  "updated_at": "2026-05-21T10:30:00Z"
}
```

**Error Response** (404 Not Found):
```json
{
  "error": {
    "code": "not_found",
    "message": "Resource not found"
  }
}
```

**Example Request**:
```bash
curl -X GET https://api.example.com/api/v1/resource/res_abc123 \
  -H "Authorization: Bearer YOUR_API_KEY"
```

---

#### List [Resources]

**GET** `/api/v1/[resource]`

**Description**: [What does this endpoint do?]

**Authentication**: Required

**Query Parameters**:

| Parameter | Type | Required | Description | Default |
|-----------|------|----------|-------------|---------|
| limit | integer | No | Number of results per page | 20 |
| offset | integer | No | Number of results to skip | 0 |
| sort | string | No | Sort field and direction | created_at:desc |
| filter[field] | string | No | Filter by field value | - |

**Success Response** (200 OK):
```json
{
  "data": [
    {
      "id": "res_abc123",
      "field1": "value",
      "created_at": "2026-05-21T10:30:00Z"
    },
    {
      "id": "res_xyz789",
      "field1": "another value",
      "created_at": "2026-05-20T15:45:00Z"
    }
  ],
  "pagination": {
    "limit": 20,
    "offset": 0,
    "total": 42,
    "has_more": true
  }
}
```

**Example Request**:
```bash
curl -X GET "https://api.example.com/api/v1/resource?limit=10&offset=0&sort=created_at:desc" \
  -H "Authorization: Bearer YOUR_API_KEY"
```

---

#### Update [Resource]

**PUT** `/api/v1/[resource]/{id}` (Full update)
**PATCH** `/api/v1/[resource]/{id}` (Partial update)

**Description**: [What does this endpoint do?]

**Authentication**: Required

**Path Parameters**:
- `id` (string, required): Unique resource identifier

**Request Body** (for PUT - all fields required):
```json
{
  "field1": "new value",
  "field2": 456
}
```

**Request Body** (for PATCH - only changed fields):
```json
{
  "field1": "new value"
}
```

**Success Response** (200 OK):
```json
{
  "id": "res_abc123",
  "field1": "new value",
  "field2": 456,
  "updated_at": "2026-05-21T11:00:00Z"
}
```

**Error Response** (409 Conflict):
```json
{
  "error": {
    "code": "version_conflict",
    "message": "Resource has been modified by another request"
  }
}
```

**Example Request**:
```bash
curl -X PATCH https://api.example.com/api/v1/resource/res_abc123 \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "field1": "new value"
  }'
```

---

#### Delete [Resource]

**DELETE** `/api/v1/[resource]/{id}`

**Description**: [What does this endpoint do?]

**Authentication**: Required

**Path Parameters**:
- `id` (string, required): Unique resource identifier

**Success Response** (204 No Content):
[Empty body]

**Error Response** (404 Not Found):
```json
{
  "error": {
    "code": "not_found",
    "message": "Resource not found"
  }
}
```

**Example Request**:
```bash
curl -X DELETE https://api.example.com/api/v1/resource/res_abc123 \
  -H "Authorization: Bearer YOUR_API_KEY"
```

---

## Pagination

All list endpoints support pagination using `limit` and `offset` parameters.

**Request**:
```
GET /api/v1/resource?limit=20&offset=40
```

**Response**:
```json
{
  "data": [...],
  "pagination": {
    "limit": 20,
    "offset": 40,
    "total": 150,
    "has_more": true
  }
}
```

**Cursor-based Pagination** (Alternative):
```
GET /api/v1/resource?limit=20&cursor=abc123
```

**Response**:
```json
{
  "data": [...],
  "pagination": {
    "limit": 20,
    "next_cursor": "def456",
    "has_more": true
  }
}
```

---

## Filtering & Sorting

### Filtering

**Exact Match**:
```
GET /api/v1/resource?filter[status]=active
```

**Multiple Filters**:
```
GET /api/v1/resource?filter[status]=active&filter[type]=premium
```

**Range Filters** (for dates/numbers):
```
GET /api/v1/resource?filter[created_at][gte]=2026-01-01&filter[created_at][lte]=2026-12-31
```

### Sorting

**Single Field**:
```
GET /api/v1/resource?sort=created_at:desc
```

**Multiple Fields**:
```
GET /api/v1/resource?sort=status:asc,created_at:desc
```

---

## Webhooks

[If your API supports webhooks]

### Webhook Events

| Event | Description | When Triggered |
|-------|-------------|----------------|
| resource.created | New resource created | POST /api/v1/resource |
| resource.updated | Resource updated | PUT/PATCH /api/v1/resource/{id} |
| resource.deleted | Resource deleted | DELETE /api/v1/resource/{id} |

### Webhook Payload

```json
{
  "event": "resource.created",
  "id": "evt_abc123",
  "created_at": "2026-05-21T10:30:00Z",
  "data": {
    "object": {
      "id": "res_abc123",
      "field1": "value",
      "field2": 123
    }
  }
}
```

### Webhook Signature Verification

All webhooks include a signature header for verification:

**Header**: `X-Webhook-Signature`

**Algorithm**: HMAC-SHA256

**Verification**:
```python
import hmac
import hashlib

def verify_webhook(payload, signature, secret):
    expected = hmac.new(
        secret.encode(),
        payload.encode(),
        hashlib.sha256
    ).hexdigest()
    return hmac.compare_digest(signature, expected)
```

### Webhook Retry Policy

- **Retry Count**: 5 attempts
- **Backoff**: Exponential (1s, 2s, 4s, 8s, 16s)
- **Timeout**: 30 seconds per attempt
- **Success**: Any 2xx response

---

## Idempotency

Use the `Idempotency-Key` header to safely retry requests.

**Request**:
```bash
curl -X POST https://api.example.com/api/v1/resource \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -H "Idempotency-Key: unique-key-123" \
  -H "Content-Type: application/json" \
  -d '{"field1": "value"}'
```

**Behavior**:
- First request with key: Creates resource
- Retry with same key: Returns cached response (no duplicate)
- Keys expire after 24 hours

---

## Versioning

**Current Version**: v1

**Versioning Strategy**: URL-based (`/api/v1/`, `/api/v2/`)

**Deprecation Policy**:
- Old versions supported for 12 months after new version release
- 6-month advance notice before deprecation
- Deprecation warnings in response headers

**Deprecated Version Header**:
```
X-API-Deprecation: version=v1; sunset=2027-01-01; link=/docs/migration
```

---

## SDKs & Client Libraries

**Official SDKs**:
- [Python](link)
- [JavaScript/TypeScript](link)
- [Ruby](link)
- [Go](link)

**Community SDKs**:
- [PHP](link)
- [Java](link)

---

## Testing & Sandbox

**Sandbox Base URL**: `https://sandbox-api.example.com`

**Test API Keys**: [How to get test keys]

**Test Data**: [Available test resources]

**Test Cards** (if payment API):
- Success: `4242 4242 4242 4242`
- Decline: `4000 0000 0000 0002`
- Insufficient funds: `4000 0000 0000 9995`

---

## Best Practices

### Error Handling
- Always check HTTP status code
- Parse error response for details
- Implement retry logic with exponential backoff
- Use idempotency keys for POST/PUT/PATCH

### Performance
- Use pagination for large result sets
- Cache responses when appropriate
- Use conditional requests (ETags) to reduce bandwidth
- Implement connection pooling

### Security
- Never log or expose API keys
- Use HTTPS only
- Rotate API keys regularly
- Validate webhook signatures
- Implement rate limiting on your side

---

## Rate Limit Example Implementation

```python
import time
import requests

def call_api_with_retry(url, headers, max_retries=3):
    for attempt in range(max_retries):
        response = requests.get(url, headers=headers)

        if response.status_code == 200:
            return response.json()

        elif response.status_code == 429:
            # Rate limited - wait and retry
            retry_after = int(response.headers.get('Retry-After', 60))
            time.sleep(retry_after)
            continue

        else:
            # Other error - raise exception
            response.raise_for_status()

    raise Exception("Max retries exceeded")
```

---

## Changelog

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | 2026-05-21 | Initial release |

---

## Support

**Documentation**: [https://docs.example.com](https://docs.example.com)

**Support Email**: support@example.com

**Status Page**: [https://status.example.com](https://status.example.com)

**Community**: [Discord/Slack/Forum link]

---

## Legal

**Terms of Service**: [link]

**Privacy Policy**: [link]

**SLA**: [link]
