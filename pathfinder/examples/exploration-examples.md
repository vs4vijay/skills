# Exploration Examples

This document contains real-world examples of using Pathfinder to explore different types of codebases. Each example shows the complete journey from "I don't know this code" to "I understand how it works."

---

## Table of Contents

1. [Example 1: Express REST API (Node.js)](#example-1-express-rest-api-nodejs)
2. [Example 2: React Application with Redux](#example-2-react-application-with-redux)
3. [Example 3: Django Web Application (Python)](#example-3-django-web-application-python)
4. [Example 4: Microservices Architecture](#example-4-microservices-architecture)
5. [Example 5: Legacy PHP Monolith](#example-5-legacy-php-monolith)

---

## Example 1: Express REST API (Node.js)

### Context

**Scenario**: You've just joined a team that maintains a task management API built with Express. You need to understand how it works to fix bugs and add features.

**Initial State**: "I just cloned the repo. I have no idea how this works."

**Goal**: Understand the architecture and be able to trace a request flow.

---

### Exploration Process

#### Step 1: High-Level Overview (15 minutes)

**Commands run**:
```bash
ls -la
cat README.md
cat package.json
tree -L 2 src/
```

**Discoveries**:

**Tech Stack**:
- Node.js + Express
- MongoDB + Mongoose (ODM)
- JWT authentication
- Redis for caching
- Jest for testing

**Project Structure**:
```
task-api/
├── src/
│   ├── routes/      - API endpoints
│   ├── controllers/ - Request handlers
│   ├── services/    - Business logic
│   ├── models/      - Mongoose schemas
│   ├── middleware/  - Auth, validation, errors
│   └── utils/       - Helper functions
├── tests/
├── config/
└── server.js        - Entry point
```

**Entry Point**: `server.js`

**Key Dependencies** (from package.json):
```json
{
  "express": "^4.18.0",
  "mongoose": "^7.0.0",
  "jsonwebtoken": "^9.0.0",
  "redis": "^4.0.0",
  "bcrypt": "^5.0.0"
}
```

**Initial Mental Model**:
"This is a REST API for managing tasks. It uses Express for HTTP, MongoDB for storage, Redis for caching, and JWT for authentication."

---

#### Step 2: Entry Point Tracing (10 minutes)

**File examined**: `server.js`

**Startup Sequence**:
```javascript
// 1. Load environment config
require('dotenv').config();

// 2. Connect to MongoDB
await mongoose.connect(process.env.MONGO_URL);

// 3. Connect to Redis
const redisClient = await redis.connect();

// 4. Initialize Express app
const app = express();

// 5. Apply global middleware
app.use(cors());
app.use(express.json());
app.use(morgan('combined'));

// 6. Mount routes
app.use('/api/auth', authRoutes);
app.use('/api/tasks', taskRoutes);
app.use('/api/users', userRoutes);

// 7. Error handling middleware
app.use(errorHandler);

// 8. Start server
app.listen(3000);
```

**Routes Mounted**:
- `/api/auth` → Authentication endpoints (login, register, logout)
- `/api/tasks` → Task CRUD operations
- `/api/users` → User management

**Diagram Created**:
```
Server Startup Flow:
1. Load .env config
2. MongoDB connection
3. Redis connection
4. Express initialization
5. Middleware setup
6. Route mounting
7. Error handler
8. Listen on port 3000
```

---

#### Step 3: Architecture Pattern (15 minutes)

**Files examined**:
- `src/routes/tasks.js`
- `src/controllers/TaskController.js`
- `src/services/TaskService.js`
- `src/models/Task.js`

**Pattern Identified**: 3-Layer MVC Architecture

**Architecture Diagram**:
```
┌─────────────────────────────┐
│    Routes (routes/)         │  ← HTTP routing
│  - Define endpoints         │
│  - Apply middleware         │
│  - Delegate to controllers  │
└──────────────┬──────────────┘
               │
┌──────────────▼──────────────┐
│  Controllers (controllers/) │  ← Request/Response handling
│  - Parse requests           │
│  - Call services            │
│  - Format responses         │
└──────────────┬──────────────┘
               │
┌──────────────▼──────────────┐
│   Services (services/)      │  ← Business logic
│  - Validation               │
│  - Business rules           │
│  - Orchestration            │
└──────────────┬──────────────┘
               │
┌──────────────▼──────────────┐
│   Models (models/)          │  ← Data access
│  - Mongoose schemas         │
│  - Database queries         │
│  - Data validation          │
└──────────────┬──────────────┘
               │
         [MongoDB]
```

**Key Pattern**: Repository-like pattern using Mongoose models

**Convention Discovered**:
- Controllers ONLY handle HTTP concerns
- Services contain ALL business logic
- Models handle database operations
- Services never import controllers (unidirectional dependency)

---

#### Step 4: Request Flow Tracing (20 minutes)

**Tracing**: POST /api/tasks (Create a task)

**Files traced**:
1. `routes/tasks.js` → Routing
2. `middleware/auth.js` → Authentication
3. `middleware/validate.js` → Validation
4. `controllers/TaskController.js` → Request handling
5. `services/TaskService.js` → Business logic
6. `models/Task.js` → Data persistence

**Complete Flow**:
```
1. Client: POST /api/tasks
   Body: { title: "Buy groceries", dueDate: "2024-12-01" }

2. routes/tasks.js
   ├─ Route: POST /api/tasks
   ├─ Middleware: authMiddleware.verify() → Sets req.user
   ├─ Middleware: validate(taskSchema) → Validates body
   └─ Handler: TaskController.create

3. controllers/TaskController.js
   async create(req, res, next) {
     const userId = req.user.id;
     const taskData = req.body;
     const task = await TaskService.createTask(userId, taskData);
     res.status(201).json({ task });
   }

4. services/TaskService.js
   async createTask(userId, taskData) {
     // Business validation
     if (new Date(taskData.dueDate) < new Date()) {
       throw new ValidationError('Due date must be in future');
     }

     // Check user hasn't exceeded task limit (100)
     const userTaskCount = await Task.countDocuments({ userId });
     if (userTaskCount >= 100) {
       throw new BusinessError('Task limit reached');
     }

     // Create task
     const task = await Task.create({
       userId,
       title: taskData.title,
       dueDate: taskData.dueDate,
       status: 'pending'
     });

     // Side effect: Emit event
     eventEmitter.emit('task.created', task);

     return task;
   }

5. models/Task.js (Mongoose)
   ├─ Validates schema
   ├─ Creates document in MongoDB
   ├─ Applies defaults (status: 'pending', createdAt)
   └─ Returns created task

6. Response: 201 Created
   { "task": { "id": "...", "title": "...", ... } }
```

**Visual Sequence Diagram**:
```
Client    Route    Auth MW    Validate MW    Controller    Service    Model    MongoDB
  │         │         │            │              │           │         │         │
  ├─POST────→        │            │              │           │         │         │
  │         ├─verify→             │              │           │         │         │
  │         ←─user───┤            │              │           │         │         │
  │         ├─validate────────────→              │           │         │         │
  │         ←─valid──────────────┤              │           │         │         │
  │         ├─create──────────────→              │           │         │         │
  │         │         │            │              ├─createTask→        │         │
  │         │         │            │              │           ├─validate│         │
  │         │         │            │              │           ├─create──→         │
  │         │         │            │              │           │         ├─INSERT──→
  │         │         │            │              │           │         ←─doc─────┤
  │         │         │            │              │           ←─task────┤         │
  │         │         │            │              ←─task──────┤         │         │
  │         ←─response─────────────┤              │           │         │         │
  ←─201─────┤         │            │              │           │         │         │
```

---

#### Step 5: Key Components (15 minutes)

**Component Map Created**:

**AuthService** (`services/AuthService.js`)
- **Purpose**: User authentication and authorization
- **Responsibilities**:
  - User login (validate credentials, generate JWT)
  - User registration (hash password, create user)
  - Token validation
  - Password reset
- **Dependencies**: UserModel, jwt library, bcrypt
- **Used By**: AuthController, authMiddleware
- **Critical**: YES (security-sensitive)

**TaskService** (`services/TaskService.js`)
- **Purpose**: Task management business logic
- **Responsibilities**:
  - Create, read, update, delete tasks
  - Task validation (due date, status transitions)
  - User task limit enforcement
  - Task search and filtering
- **Dependencies**: Task model, User model
- **Used By**: TaskController
- **Critical**: YES (core feature)

**authMiddleware** (`middleware/auth.js`)
- **Purpose**: Protect routes requiring authentication
- **How it works**:
  1. Extract JWT from Authorization header
  2. Verify token signature
  3. Decode user info
  4. Attach req.user = { id, email, role }
  5. Call next() or return 401
- **Used By**: All protected routes
- **Critical**: YES (security)

---

#### Step 6: External Dependencies (10 minutes)

**External Systems Identified**:

**MongoDB**:
- **Purpose**: Primary data store
- **Connection**: `mongoose.connect(process.env.MONGO_URL)`
- **Collections**: users, tasks
- **Location**: config/database.js

**Redis**:
- **Purpose**: Session storage and caching
- **Connection**: config/redis.js
- **Use Cases**:
  - Session storage for logged-in users
  - Cache frequently accessed tasks
  - Rate limiting

**No external APIs** - Self-contained system

---

#### Step 7: Configuration (5 minutes)

**Environment Variables** (.env):
```
NODE_ENV=development
PORT=3000
MONGO_URL=mongodb://localhost:27017/tasks
REDIS_URL=redis://localhost:6379
JWT_SECRET=your-secret-key
JWT_EXPIRES_IN=7d
LOG_LEVEL=debug
```

**Config Files**:
- `config/database.js`: MongoDB connection
- `config/redis.js`: Redis client
- `config/logger.js`: Winston logger setup

---

#### Step 8: Testing Strategy (10 minutes)

**Test Organization**:
```
tests/
├── unit/
│   ├── services/       - Service layer tests (mocked dependencies)
│   └── utils/          - Utility function tests
├── integration/
│   └── api/            - API endpoint tests (real DB)
└── helpers/
    ├── factories.js    - Test data factories
    └── setup.js        - Test environment setup
```

**Testing Approach**:

**Unit Tests** (example: `tests/unit/services/TaskService.test.js`):
- Mock Task model
- Test business logic in isolation
- Test validation rules
- Test error handling

**Integration Tests** (example: `tests/integration/api/tasks.test.js`):
- Use real test database
- Test full HTTP request → response flow
- Verify database state changes
- Test authentication and authorization

**Test Utilities**:
- `factories.js`: Create test users, tasks
- `setup.js`: Setup/teardown test database

---

#### Step 9: Common Tasks (5 minutes)

**How to Add a New Endpoint**:

1. **Define route** in `src/routes/[resource].js`:
   ```javascript
   router.post('/', authMiddleware, validate(schema), Controller.create);
   ```

2. **Create controller method** in `src/controllers/[Resource]Controller.js`:
   ```javascript
   async create(req, res, next) {
     const result = await Service.create(req.user.id, req.body);
     res.status(201).json({ data: result });
   }
   ```

3. **Implement service** in `src/services/[Resource]Service.js`:
   ```javascript
   async create(userId, data) {
     // Business logic
     return await Model.create({ userId, ...data });
   }
   ```

4. **Add tests**:
   - Unit: `tests/unit/services/[Resource]Service.test.js`
   - Integration: `tests/integration/api/[resource].test.js`

---

#### Step 10: Gotchas Discovered (10 minutes)

**Gotcha 1: Task Limit Not Enforced on Updates**:
- **Issue**: `TaskService.createTask()` checks 100-task limit, but `updateTask()` doesn't
- **Impact**: Users can bypass limit by updating deleted tasks
- **Location**: `services/TaskService.js:42`
- **TODO**: Add limit check to update method

**Gotcha 2: Redis Cache Not Invalidated on Delete**:
- **Issue**: Cached tasks not cleared when deleted
- **Impact**: Deleted tasks still appear in cached list results
- **Location**: `services/TaskService.js:deleteTask()`
- **Workaround**: Cache TTL is 5 minutes
- **TODO**: Invalidate cache on delete

**Gotcha 3: No Pagination on List Endpoint**:
- **Issue**: GET /api/tasks returns ALL tasks (no limit)
- **Impact**: Performance degrades with many tasks
- **Location**: `controllers/TaskController.js:list()`
- **TODO**: Add pagination (?page=1&limit=20)

**Legacy Pattern: Direct Model Usage in Old Routes**:
- **Issue**: Some routes in `routes/legacy/` use Task model directly
- **Modern Pattern**: Use TaskService
- **Why**: Bypasses business logic, hard to test
- **TODO**: Refactor to use service layer

---

### Final Mental Model

**System Understanding**:
"This is a REST API for task management built with Express and MongoDB. It follows a clean 3-layer architecture: Routes handle HTTP, Controllers orchestrate, Services contain business logic, and Mongoose Models handle data. Authentication uses JWT tokens validated by middleware. Redis caches frequently accessed data. The system is well-tested with both unit and integration tests. Main gotchas are around cache invalidation and lack of pagination."

**Time Spent**: ~2 hours

**Confidence Level**: Can now:
- ✅ Add new endpoints following existing patterns
- ✅ Trace bugs through the request flow
- ✅ Write tests for new features
- ✅ Understand where to put new code
- ✅ Avoid known gotchas

---

## Example 2: React Application with Redux

### Context

**Scenario**: Exploring a React e-commerce frontend with Redux for state management.

**Initial State**: "I know React but not this specific codebase."

**Goal**: Understand component structure and data flow.

---

### Exploration Process

#### Step 1: High-Level Overview

**Tech Stack**:
- React 18
- Redux Toolkit for state management
- React Router for navigation
- Tailwind CSS for styling
- Vite for building

**Directory Structure**:
```
src/
├── components/      - Reusable UI components
├── pages/           - Route-level page components
├── features/        - Redux slices (by feature)
├── api/             - API client code
├── hooks/           - Custom React hooks
├── utils/           - Helper functions
└── App.jsx          - Root component
```

#### Step 2: Entry Point

**File**: `src/main.jsx`

```javascript
// 1. Create Redux store
const store = configureStore({
  reducer: {
    products: productsReducer,
    cart: cartReducer,
    auth: authReducer
  }
});

// 2. Render app
ReactDOM.render(
  <Provider store={store}>
    <BrowserRouter>
      <App />
    </BrowserRouter>
  </Provider>,
  document.getElementById('root')
);
```

**App Structure**:
```javascript
// App.jsx
<Routes>
  <Route path="/" element={<HomePage />} />
  <Route path="/products" element={<ProductsPage />} />
  <Route path="/products/:id" element={<ProductDetailPage />} />
  <Route path="/cart" element={<CartPage />} />
  <Route path="/checkout" element={<CheckoutPage />} />
</Routes>
```

#### Step 3: Architecture - Redux State

**State Shape** (from store configuration):
```javascript
{
  products: {
    items: [],
    loading: false,
    error: null
  },
  cart: {
    items: [],
    total: 0
  },
  auth: {
    user: null,
    token: null,
    isAuthenticated: false
  }
}
```

**Redux Slices** (features/):
- `productsSlice.js`: Product catalog state
- `cartSlice.js`: Shopping cart state
- `authSlice.js`: Authentication state

#### Step 4: Data Flow - Adding to Cart

**Tracing**: User clicks "Add to Cart" button

**Flow**:
```
1. User clicks button in ProductCard component
   ↓
2. Component dispatches action:
   dispatch(addToCart({ productId, quantity }))
   ↓
3. Redux Toolkit cartSlice reducer:
   - Finds product by ID
   - Checks if already in cart
   - If yes: Increment quantity
   - If no: Add new item
   - Recalculate total
   ↓
4. State updates:
   cart.items = [...items, newItem]
   cart.total = calculateTotal(items)
   ↓
5. Components re-render:
   - CartBadge shows updated count
   - CartPage shows new item
```

**Component Tree**:
```
<ProductsPage>
  └─ <ProductGrid>
      └─ <ProductCard> ← Dispatches action
          ├─ <ProductImage>
          ├─ <ProductInfo>
          └─ <AddToCartButton> ← Click here

<Header>
  └─ <CartBadge> ← Shows count (subscribed to cart.items.length)
```

#### Step 5: API Integration

**API Client** (`api/client.js`):
```javascript
// Using axios
const apiClient = axios.create({
  baseURL: process.env.VITE_API_URL,
  headers: {
    'Content-Type': 'application/json'
  }
});

// Interceptor for auth token
apiClient.interceptors.request.use(config => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});
```

**Async Actions** (features/productsSlice.js):
```javascript
export const fetchProducts = createAsyncThunk(
  'products/fetch',
  async () => {
    const response = await apiClient.get('/products');
    return response.data;
  }
);

// In component:
useEffect(() => {
  dispatch(fetchProducts());
}, []);
```

#### Step 6: Component Patterns

**Pattern 1: Container/Presentational**:
- `pages/ProductsPage.jsx`: Container (connects to Redux)
- `components/ProductGrid.jsx`: Presentational (receives props)

**Pattern 2: Custom Hooks**:
- `hooks/useAuth.js`: Encapsulates auth logic
- `hooks/useCart.js`: Encapsulates cart operations

**Example**:
```javascript
// hooks/useCart.js
export function useCart() {
  const dispatch = useDispatch();
  const cart = useSelector(state => state.cart);

  const addItem = (product) => {
    dispatch(addToCart(product));
  };

  const removeItem = (productId) => {
    dispatch(removeFromCart(productId));
  };

  return { cart, addItem, removeItem };
}

// In component:
const { cart, addItem } = useCart();
```

#### Gotchas Discovered

**Gotcha 1: Cart State Not Persisted**:
- Refreshing page clears cart
- TODO: Add localStorage persistence

**Gotcha 2: No Optimistic Updates**:
- Adding to cart waits for API response
- Could be instant with optimistic update

---

### Final Mental Model

**Understanding**:
"This React app uses Redux Toolkit for centralized state management. Components are organized into reusable components and page-level components. Data flows: Component → Dispatch Action → Reducer → State Update → Component Re-render. API calls are handled with async thunks. Custom hooks encapsulate reusable logic."

**Time Spent**: ~1.5 hours

---

## Example 3: Django Web Application (Python)

### Context

**Scenario**: Blog platform built with Django.

**Tech Stack**:
- Python 3.11 + Django 4.2
- PostgreSQL database
- Django templates (server-side rendering)
- Celery for background tasks

### Architecture Discovery

**Django Project Structure**:
```
myproject/
├── blog/              - Blog app
│   ├── models.py      - Database models
│   ├── views.py       - View functions
│   ├── urls.py        - URL routing
│   ├── forms.py       - Form definitions
│   └── templates/     - HTML templates
├── users/             - User management app
├── myproject/         - Project settings
│   ├── settings.py
│   ├── urls.py
│   └── wsgi.py
└── manage.py          - Django CLI
```

**Django MVT Pattern** (Model-View-Template):
```
┌─────────────────┐
│   URLs (urls.py)│ ← Route mapping
└────────┬────────┘
         │
┌────────▼────────┐
│ Views (views.py)│ ← Request handling + business logic
└────────┬────────┘
         │
    ┌────▼─────┐
    │ Models   │ ← Database ORM
    └──────────┘
         │
    ┌────▼─────┐
    │Templates │ ← HTML rendering
    └──────────┘
```

### Request Flow: View a Blog Post

```
1. URL: /blog/post/my-first-post/
   ↓
2. urls.py matches pattern: blog/<slug:slug>/
   ↓
3. Calls view: blog.views.post_detail(request, slug)
   ↓
4. View function:
   - Fetches Post.objects.get(slug=slug)
   - Increments view count
   - Renders template with context
   ↓
5. Template: blog/post_detail.html
   - Receives post object
   - Renders HTML
   ↓
6. Returns HttpResponse with rendered HTML
```

---

## Example 4: Microservices Architecture

### Context

**Scenario**: E-commerce platform with microservices.

**Services Identified**:
```
┌─────────────┐   ┌─────────────┐   ┌─────────────┐
│   Product   │   │    Order    │   │    User     │
│   Service   │   │   Service   │   │   Service   │
└──────┬──────┘   └──────┬──────┘   └──────┬──────┘
       │                 │                  │
       └─────────────────┴──────────────────┘
                         │
                    [API Gateway]
                         │
                    [Load Balancer]
                         │
                      [Client]
```

**Inter-Service Communication**:
- Sync: REST APIs between services
- Async: RabbitMQ message queue for events

**Service Discovery**: Each service registers with Consul

### Exploration Approach

1. **Map services**: Identify all microservices
2. **Understand boundaries**: What each service owns
3. **Trace communication**: How services talk to each other
4. **Find shared dependencies**: Databases, message queues
5. **Document deployment**: How services are deployed

**Service Boundary Example**:

**Product Service**:
- Owns: Product catalog, inventory
- Endpoints: GET/POST/PUT/DELETE /products
- Database: products_db (PostgreSQL)
- Events Published: product.created, product.updated

**Order Service**:
- Owns: Order processing, order history
- Endpoints: GET/POST /orders
- Database: orders_db (PostgreSQL)
- Events Consumed: product.updated (to check inventory)
- Events Published: order.created

---

## Example 5: Legacy PHP Monolith

### Context

**Scenario**: Inherited 10-year-old PHP e-commerce site. No documentation. Spaghetti code.

**Challenges**:
- No clear architecture
- Mixed PHP and HTML
- Direct SQL queries (no ORM)
- Global variables everywhere
- No tests

### Exploration Strategy

**Step 1: Find Entry Points**:
- `index.php`: Main entry
- `.htaccess`: Routing rules

**Step 2: Map File Organization**:
```
/
├── index.php           - Main entry
├── config.php          - DB connection, globals
├── includes/           - Shared PHP files
├── pages/              - Individual page handlers
│   ├── products.php
│   ├── cart.php
│   └── checkout.php
└── templates/          - HTML snippets
```

**Step 3: Understand Data Flow**:
- Every page includes `config.php` (DB connection)
- Pages do direct SQL queries
- HTML mixed with PHP logic
- Session used for cart state

**Step 4: Identify Patterns** (or lack thereof):
- No MVC
- No routing framework
- Direct includes
- SQL injection vulnerabilities

**Step 5: Create Safety Documentation**:
- Document current behavior
- Identify critical paths
- List known bugs
- Plan incremental refactoring

**Gotchas Found**:
- Cart stored in SESSION (lost on timeout)
- No CSRF protection
- SQL injection vulnerabilities
- No password hashing (plain text!)
- No error handling (errors shown to users)

**Refactoring Plan**:
1. Add tests for critical flows
2. Extract business logic to classes
3. Implement proper authentication
4. Use prepared statements
5. Add error logging

---

## Summary: Exploration Techniques Demonstrated

### Across All Examples

**Universal Patterns**:
1. **Start broad**: README, package files, directory structure
2. **Find entry points**: Where does execution start?
3. **Identify architecture**: What pattern is used?
4. **Trace data flow**: Follow a request end-to-end
5. **Map components**: What exists and how does it connect?
6. **Surface gotchas**: What's non-obvious or broken?

**Adaptation by Type**:
- **REST APIs**: Focus on routes, middleware, data flow
- **Frontend**: Focus on components, state, user interactions
- **Full-stack frameworks**: Understand framework conventions (Django MVT, Rails MVC)
- **Microservices**: Map service boundaries and communication
- **Legacy systems**: Document current state, identify risks, plan refactoring

**Time Investment**:
- Simple codebase: 1-2 hours
- Medium complexity: 2-4 hours
- Complex/microservices: 4-8 hours
- Legacy mess: Ongoing documentation

**Outcome**:
Go from "I don't know this code" to "I understand the architecture and can make changes confidently."

---

**Next Steps**: Apply these techniques to your own codebase exploration!
