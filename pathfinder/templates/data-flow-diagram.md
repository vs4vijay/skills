# Data Flow Diagram

**Feature**: [Feature or endpoint being traced]
**Example Request**: [e.g., "POST /api/orders - Create new order"]
**Date**: [When this was documented]
**Author**: [Who created this]

---

## Overview

**Purpose**: [What this flow accomplishes]
**Trigger**: [What initiates this flow - e.g., "User clicks 'Place Order' button"]
**Expected Outcome**: [What should happen when successful]

---

## Request Details

### HTTP Request

```
[HTTP METHOD] [URL PATH]
Headers:
  Authorization: Bearer [token]
  Content-Type: application/json

Body:
{
  "[field1]": "[value]",
  "[field2]": "[value]",
  "[field3]": "[value]"
}
```

### Input Data

| Field | Type | Required | Description | Validation |
|-------|------|----------|-------------|------------|
| [field1] | [type] | Yes/No | [Description] | [Rules] |
| [field2] | [type] | Yes/No | [Description] | [Rules] |
| [field3] | [type] | Yes/No | [Description] | [Rules] |

---

## Flow Diagram (Visual)

### Sequence Diagram

```
Client          Middleware      Controller      Service         Repository      Database
  │                 │                │              │                │              │
  ├─[REQUEST]───────→              │              │                │              │
  │                 │                │              │                │              │
  │              [AUTH CHECK]        │              │                │              │
  │                 ├─verify token───┤              │                │              │
  │                 ←─user info──────┤              │                │              │
  │                 │                │              │                │              │
  │              [VALIDATION]        │              │                │              │
  │                 ├─validate────────┤              │                │              │
  │                 ←─valid───────────┤              │                │              │
  │                 │                │              │                │              │
  │                 ├─route to handler→             │                │              │
  │                 │                ├─call service→                │              │
  │                 │                │              ├─business logic┤              │
  │                 │                │              ├─validate rules┤              │
  │                 │                │              ├─save data─────→             │
  │                 │                │              │                ├─transaction→
  │                 │                │              │                ├─INSERT──────→
  │                 │                │              │                ←─result──────┤
  │                 │                │              │                ←─commit──────┤
  │                 │                │              ←─entity─────────┤              │
  │                 │                ←─response─────┤                │              │
  │                 ←─format response┤              │                │              │
  ←─[RESPONSE]──────┤                │              │                │              │
  │                 │                │              │                │              │
```

### Layer Flow

```
┌─────────────────────────────────────────────────────────────┐
│ 1. ENTRY - Client Request                                   │
│    POST /api/[resource]                                     │
│    Headers: { Authorization, Content-Type }                 │
│    Body: { [data] }                                         │
└────────────────────────┬────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────┐
│ 2. MIDDLEWARE CHAIN - Pre-processing                        │
│    ├─ CORS → Allow origin                                  │
│    ├─ Body Parser → Parse JSON to req.body                 │
│    ├─ Auth → Verify JWT → Set req.user                     │
│    ├─ Validation → Check schema → Validate input           │
│    └─ Rate Limiter → Check limits                          │
└────────────────────────┬────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────┐
│ 3. CONTROLLER - Request Handling                            │
│    File: [path/to/controller.js]                           │
│    Function: [ControllerName].[methodName]()               │
│    ├─ Extract data from req.body, req.params, req.user     │
│    ├─ Call service layer                                   │
│    └─ Format response                                       │
└────────────────────────┬────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────┐
│ 4. SERVICE - Business Logic                                 │
│    File: [path/to/service.js]                              │
│    Function: [ServiceName].[methodName]()                  │
│    ├─ Validate business rules                              │
│    ├─ Call other services if needed                        │
│    ├─ Transform data                                        │
│    ├─ Call repository to persist                           │
│    └─ Trigger side effects (email, events)                 │
└────────────────────────┬────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────┐
│ 5. REPOSITORY - Data Access                                 │
│    File: [path/to/repository.js]                           │
│    Function: [RepositoryName].[methodName]()               │
│    ├─ Start transaction (if needed)                        │
│    ├─ Build query via ORM                                  │
│    ├─ Execute database operations                          │
│    ├─ Commit/rollback transaction                          │
│    └─ Return data model                                     │
└────────────────────────┬────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────┐
│ 6. DATABASE - Persistence                                   │
│    Database: [PostgreSQL, MongoDB, etc.]                    │
│    ├─ Execute SQL/NoSQL query                              │
│    ├─ Apply constraints and validations                    │
│    ├─ Update indexes                                        │
│    └─ Return affected rows/documents                        │
└────────────────────────┬────────────────────────────────────┘
                         │
                    [RESPONSE PATH]
                         │
┌────────────────────────▼────────────────────────────────────┐
│ 7. TRANSFORM & RESPOND                                       │
│    ├─ Transform entity to DTO                              │
│    ├─ Add metadata (timestamps, links)                     │
│    ├─ Set HTTP status code                                 │
│    └─ Send JSON response                                    │
└────────────────────────┬────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────┐
│ 8. CLIENT RECEIVES RESPONSE                                  │
│    Status: [201 Created]                                    │
│    Body: { [response data] }                               │
└─────────────────────────────────────────────────────────────┘
```

---

## Step-by-Step Breakdown

### Step 1: Client Request
**File**: N/A (external)

**What Happens**:
- Client sends HTTP request
- Request includes authentication token in header
- Request body contains data to process

**Data State**:
```javascript
{
  // Raw HTTP request
  method: "[METHOD]",
  url: "[URL]",
  headers: { ... },
  body: { ... }
}
```

---

### Step 2: Middleware Chain
**Files**:
- `[middleware/auth.js]`
- `[middleware/validation.js]`
- `[middleware/rateLimit.js]`

**What Happens**:

1. **CORS Middleware** (`[file]`)
   - Checks request origin
   - Sets CORS headers
   - Allows/denies cross-origin requests

2. **Body Parser** (`[file]`)
   - Parses JSON body
   - Attaches to `req.body`

3. **Authentication** (`[file]`)
   - Extracts JWT from Authorization header
   - Verifies token signature
   - Decodes user information
   - Attaches `req.user = { id, email, role }`
   - **If fails**: Returns 401 Unauthorized

4. **Validation** (`[file]`)
   - Validates request against schema
   - Checks required fields, types, formats
   - **If fails**: Returns 400 Bad Request with error details

5. **Rate Limiter** (`[file]`)
   - Checks request count for user/IP
   - **If exceeded**: Returns 429 Too Many Requests

**Data State After**:
```javascript
{
  req: {
    body: { [validated data] },
    user: { id: 123, email: "...", role: "..." },
    params: { ... },
    query: { ... }
  }
}
```

---

### Step 3: Controller Layer
**File**: `[routes/resource.js]` + `[controllers/ResourceController.js]`

**What Happens**:

1. **Route Handler** matches path and method
2. **Controller Method** is called: `[ControllerName].[method](req, res, next)`
3. Extracts data from request:
   ```javascript
   const userId = req.user.id;
   const data = req.body;
   ```
4. Calls service layer:
   ```javascript
   const result = await [ServiceName].[method](userId, data);
   ```
5. Formats response:
   ```javascript
   res.status(201).json({
     success: true,
     data: result
   });
   ```

**Error Handling**:
- Catches errors from service layer
- Formats error response
- Logs error details
- Returns appropriate HTTP status

**Data Transformations**:
- **Input**: HTTP request object
- **Output**: Service layer call with clean data
- **Response**: Formatted JSON response

---

### Step 4: Service Layer
**File**: `[services/ResourceService.js]`

**What Happens**:

**Function**: `[ServiceName].[methodName](params)`

1. **Business Validation**:
   ```javascript
   if (![business rule]) {
     throw new BusinessError("[error message]");
   }
   ```

2. **Orchestrate Operations**:
   - Call other services if needed
   - Validate business rules
   - Calculate derived values
   - Apply business logic

3. **Data Transformation**:
   ```javascript
   const transformedData = {
     [field]: [transform value],
     [computed]: [calculate value]
   };
   ```

4. **Persist Data**:
   ```javascript
   const entity = await [Repository].[method](transformedData);
   ```

5. **Side Effects**:
   - Send emails
   - Emit events
   - Update cache
   - Call external APIs

6. **Return Result**:
   ```javascript
   return entity;
   ```

**Business Rules Applied**:
- [Rule 1]: [Description]
- [Rule 2]: [Description]
- [Rule 3]: [Description]

**Data State**:
```javascript
// Input
{ [service input data] }

// After transformation
{ [transformed data ready for persistence] }

// Output
{ [created/updated entity] }
```

---

### Step 5: Repository Layer
**File**: `[repositories/ResourceRepository.js]`

**What Happens**:

**Function**: `[RepositoryName].[methodName](data)`

1. **Start Transaction** (if needed):
   ```javascript
   const transaction = await db.transaction();
   ```

2. **Build Query**:
   ```javascript
   const query = Model.create({
     [field1]: data.[field1],
     [field2]: data.[field2]
   });
   ```

3. **Execute Database Operations**:
   - INSERT, UPDATE, DELETE, or SELECT
   - May involve multiple tables
   - Apply database constraints

4. **Handle Related Entities**:
   ```javascript
   // Create related records
   await RelatedModel.create({ ... }, { transaction });
   ```

5. **Commit/Rollback**:
   ```javascript
   await transaction.commit();
   // or on error:
   await transaction.rollback();
   ```

6. **Return Entity**:
   ```javascript
   return createdEntity;
   ```

**Database Operations**:
- **Tables Affected**: [table1, table2, table3]
- **Operation Type**: [INSERT, UPDATE, DELETE]
- **Transaction**: [Yes/No]

**Data State**:
```javascript
// Input (from service)
{ [data to persist] }

// Database operation
// INSERT INTO [table] VALUES (...)

// Output (from database)
{
  id: [generated id],
  [fields]: [values],
  createdAt: [timestamp],
  updatedAt: [timestamp]
}
```

---

### Step 6: Database Layer
**Database**: [PostgreSQL, MongoDB, etc.]
**Tables/Collections**: [table names]

**What Happens**:

1. **Receive Query** from ORM/query builder
2. **Apply Constraints**:
   - Primary key generation
   - Foreign key checks
   - Unique constraints
   - NOT NULL checks
   - Data type validation

3. **Execute Query**:
   ```sql
   [SQL query that gets executed]
   ```

4. **Update Indexes**:
   - Update relevant indexes
   - Maintain statistics

5. **Return Results**:
   - Return inserted/updated records
   - Include generated IDs and timestamps

**Data Changes**:
| Table | Operation | Fields Changed |
|-------|-----------|----------------|
| [table1] | INSERT | [fields] |
| [table2] | UPDATE | [fields] |
| [table3] | DELETE | [N/A] |

---

### Step 7: Response Path

**What Happens** (back up the stack):

1. **Repository** → **Service**:
   - Returns created entity
   ```javascript
   return entity;
   ```

2. **Service** → **Controller**:
   - Returns business object
   ```javascript
   return result;
   ```

3. **Controller** → **Middleware**:
   - Transforms to DTO (Data Transfer Object)
   - Adds metadata
   ```javascript
   const response = {
     success: true,
     data: toDTO(result),
     timestamp: new Date().toISOString()
   };
   ```

4. **Send Response**:
   ```javascript
   res.status(201).json(response);
   ```

**Data Transformation**:
```javascript
// Entity (from database)
{
  id: 123,
  userId: 456,
  [internal fields],
  [timestamps]
}

// DTO (sent to client)
{
  id: 123,
  [public fields],
  createdAt: "[ISO timestamp]",
  _links: {
    self: "/api/resource/123"
  }
}
```

---

### Step 8: Client Receives Response

**HTTP Response**:
```
Status: [201 Created]
Headers:
  Content-Type: application/json
  X-Request-Id: [uuid]

Body:
{
  "success": true,
  "data": {
    "id": [id],
    "[field1]": "[value1]",
    "[field2]": "[value2]",
    "createdAt": "[timestamp]"
  }
}
```

---

## Error Flows

### Error Scenario 1: [Validation Error]

```
Client → Middleware → [VALIDATION FAILS]
                          ↓
                      400 Bad Request
                          ↓
                      ← Client
```

**What Happens**:
- Validation middleware checks request
- Finds invalid data (e.g., missing required field)
- Returns 400 with error details
- Request never reaches controller

**Error Response**:
```json
{
  "error": "Validation Error",
  "details": [
    {
      "field": "[field]",
      "message": "[error message]"
    }
  ]
}
```

---

### Error Scenario 2: [Business Logic Error]

```
Client → Middleware → Controller → Service → [BUSINESS RULE FAILS]
                                                      ↓
                                              throw BusinessError
                                                      ↓
                                  ← Controller catches error
                                                      ↓
                                              400 Bad Request
                                                      ↓
                                                  ← Client
```

**What Happens**:
- Service layer validates business rules
- Rule fails (e.g., insufficient inventory)
- Throws business error
- Controller catches and formats error
- Returns 400 with message

**Error Response**:
```json
{
  "error": "Business Error",
  "message": "[error message]",
  "code": "[ERROR_CODE]"
}
```

---

### Error Scenario 3: [Database Error]

```
Client → ... → Service → Repository → Database → [QUERY FAILS]
                                                       ↓
                                               throw DBError
                                                       ↓
                                  Repository rolls back transaction
                                                       ↓
                                           ← Service catches
                                                       ↓
                                               Log error
                                                       ↓
                                           500 Internal Error
                                                       ↓
                                                   ← Client
```

**What Happens**:
- Database operation fails (e.g., constraint violation, connection error)
- Repository catches error
- Rolls back transaction
- Logs error details
- Throws generic error (don't expose DB internals)
- Returns 500 to client

**Error Response**:
```json
{
  "error": "Internal Server Error",
  "message": "An error occurred while processing your request",
  "requestId": "[uuid for tracking]"
}
```

---

## Side Effects

### During This Flow

**[Side Effect 1]** (e.g., Send Email)
- **When**: After successful database commit
- **Where**: `[services/EmailService.js]`
- **What**: Send confirmation email
- **Async**: Yes/No
- **Failure Handling**: [How failures are handled]

**[Side Effect 2]** (e.g., Update Cache)
- **When**: After entity creation
- **Where**: `[services/CacheService.js]`
- **What**: Invalidate related cache entries
- **Async**: Yes/No
- **Failure Handling**: [How failures are handled]

**[Side Effect 3]** (e.g., Emit Event)
- **When**: After successful creation
- **Where**: `[events/emitter.js]`
- **What**: Emit "[event name]" event
- **Async**: Yes/No
- **Subscribers**: [Who listens to this event]

---

## State Changes

### Database State

**Before**:
```
[Table]: [N] records
[Related Table]: [M] records
[Cache]: [cache state]
```

**After**:
```
[Table]: [N+1] records (new record with id=[X])
[Related Table]: [M+K] records (related records created)
[Cache]: [cache invalidated/updated]
```

### System State

**[State Change 1]**:
- **What Changed**: [Description]
- **Where**: [Component/service affected]
- **Impact**: [Who/what is affected]

---

## Performance Considerations

### Database Queries

**Number of Queries**: [X queries total]
- [Query 1]: [Description]
- [Query 2]: [Description]

**Optimizations Applied**:
- [Optimization 1]: [e.g., "Eager loading to avoid N+1"]
- [Optimization 2]: [e.g., "Index on [field]"]

### Potential Bottlenecks

**[Bottleneck 1]**:
- **What**: [Description]
- **When**: [Under what conditions]
- **Mitigation**: [How it's addressed]

---

## Testing This Flow

### Unit Tests

**Test Service Layer** (`[test file]`):
```javascript
// Mock dependencies
// Test business logic in isolation
// Verify correct repository calls
```

**Test Repository Layer** (`[test file]`):
```javascript
// Use test database
// Verify correct database operations
// Test transaction handling
```

### Integration Tests

**Test Full Flow** (`[test file]`):
```javascript
// Send HTTP request to endpoint
// Verify response status and body
// Check database state changes
// Verify side effects occurred
```

---

## Monitoring & Logging

### What's Logged

**Request Level**:
- Request ID: [uuid]
- User ID: [from auth]
- Endpoint: [METHOD] [PATH]
- Start time

**Service Level**:
- Business operations performed
- External API calls
- Validation failures

**Database Level**:
- Query execution time
- Slow queries (> [X]ms)

**Response Level**:
- Response status
- Response time
- Errors (if any)

**Example Log**:
```json
{
  "requestId": "[uuid]",
  "userId": 123,
  "method": "POST",
  "path": "/api/resource",
  "duration": "245ms",
  "status": 201,
  "timestamp": "[ISO timestamp]"
}
```

---

## Related Flows

- **[Related Flow 1]**: [Link to other flow diagram]
- **[Related Flow 2]**: [Link to other flow diagram]

---

**Document Version**: [Version]
**Last Updated**: [Date]
