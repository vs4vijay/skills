# Code Patterns: Simple vs Over-Engineered

Real examples of applying 10x principles to everyday code.

## Pattern 1: Configuration

### ❌ Over-Engineered

```typescript
// Creating unnecessary abstraction for simple config
interface IConfigurationProvider {
  get<T>(key: string): T | undefined
  set<T>(key: string, value: T): void
  has(key: string): boolean
  delete(key: string): boolean
}

class EnvironmentConfigurationProvider implements IConfigurationProvider {
  private cache: Map<string, any>

  constructor() {
    this.cache = new Map()
  }

  get<T>(key: string): T | undefined {
    if (this.cache.has(key)) {
      return this.cache.get(key) as T
    }
    const value = process.env[key]
    if (value) {
      this.cache.set(key, value)
    }
    return value as unknown as T
  }

  // ... more boilerplate
}

const configProvider = new EnvironmentConfigurationProvider()
const apiUrl = configProvider.get<string>('API_URL') ?? 'http://localhost:3000'
```

**Problems:**
- Interface for single implementation
- Caching that doesn't help (env vars don't change)
- Complex type casting
- 50+ lines for simple config access

### ✅ Simple

```typescript
// Direct and clear
const config = {
  apiUrl: process.env.API_URL ?? 'http://localhost:3000',
  apiKey: process.env.API_KEY ?? '',
  dbUrl: process.env.DATABASE_URL ?? 'postgresql://localhost/dev',
  port: parseInt(process.env.PORT ?? '3000', 10)
}

export default config
```

**Benefits:**
- 5 lines instead of 50+
- Type-safe (no generic casting)
- Easy to test (mock the import)
- Clear what config exists
- No unnecessary abstractions

---

## Pattern 2: Error Handling

### ❌ Over-Defensive

```typescript
// Handling errors that can't happen
function calculateDiscount(items: Item[]): number {
  // These checks are redundant - TypeScript guarantees types
  if (!items) {
    throw new Error('Items is required')
  }
  if (!Array.isArray(items)) {
    throw new Error('Items must be an array')
  }

  let total = 0
  for (const item of items) {
    if (!item) continue // Skip nulls that can't exist
    if (typeof item.price !== 'number') continue // Type system guarantees this
    if (item.price < 0) continue // Maybe valid, but should be at data source

    total += item.price
  }

  if (typeof total !== 'number') { // Impossible
    throw new Error('Total must be a number')
  }

  return total
}
```

**Problems:**
- Validating guarantees from type system
- Defensive against impossible states
- Slow (unnecessary checks)
- Hides real issues (price < 0 should be caught earlier)

### ✅ Trust Types, Validate Boundaries

```typescript
// Internal function - trust the types
function calculateDiscount(items: Item[]): number {
  return items.reduce((sum, item) => sum + item.price, 0)
}

// Validate at system boundary (user input, API)
function handleCheckout(req: Request): Response {
  // Parse and validate user input
  const cartData = checkoutSchema.parse(req.body)

  // Internal functions can trust types
  const total = calculateDiscount(cartData.items)
  const discount = applyPromo(cartData.promoCode)

  return { total: total - discount }
}
```

**Benefits:**
- Clean internal functions
- Validation only where needed
- Fast (no redundant checks)
- Clear boundary between trusted/untrusted data

---

## Pattern 3: Abstraction

### ❌ Premature Abstraction

```typescript
// Single use case, but built like a library
abstract class DataFetcher<T> {
  abstract fetch(): Promise<T>
  abstract cache(): boolean
  abstract transform(data: any): T
}

class UserDataFetcher extends DataFetcher<User> {
  async fetch(): Promise<User> {
    const response = await api.get('/user')
    return this.transform(response.data)
  }

  cache(): boolean {
    return true
  }

  transform(data: any): User {
    return {
      id: data.id,
      name: data.name,
      email: data.email
    }
  }
}

// Only used once:
const fetcher = new UserDataFetcher()
const user = await fetcher.fetch()
```

**Problems:**
- Abstract class for single use
- Unnecessary transform method
- Complex for a simple API call
- Hard to understand what actually happens

### ✅ Simple Until Third Use Case

```typescript
// Direct - extract when you have 3+ similar cases
async function getUser(): Promise<User> {
  const response = await api.get<User>('/user')
  return response.data
}

const user = await getUser()
```

**When to abstract?** After third similar function:

```typescript
// NOW extract (3+ similar cases)
async function fetchApi<T>(endpoint: string): Promise<T> {
  const response = await api.get<T>(endpoint)
  return response.data
}

const user = await fetchApi<User>('/user')
const posts = await fetchApi<Post[]>('/posts')
const comments = await fetchApi<Comment[]>('/comments')
```

---

## Pattern 4: Utilities

### ❌ Utils Hell

```typescript
// Creating utilities for one-time operations
export class StringUtils {
  static capitalize(str: string): string {
    return str.charAt(0).toUpperCase() + str.slice(1)
  }

  static lowercase(str: string): string {
    return str.toLowerCase()
  }

  static uppercase(str: string): string {
    return str.toUpperCase()
  }

  // ... 30 more trivial wrappers
}

// Usage
const name = StringUtils.capitalize(StringUtils.lowercase(input))
```

**Problems:**
- Wrappers around built-ins
- Discoverability issues
- No real value added
- Yet another thing to remember

### ✅ Use Built-ins

```typescript
// Just use JavaScript
const name = input.toLowerCase()
const capitalName = name.charAt(0).toUpperCase() + name.slice(1)

// Or if you use it 3+ times, make a focused helper:
function capitalize(str: string): string {
  return str.charAt(0).toUpperCase() + str.slice(1)
}
```

---

## Pattern 5: Feature Flags

### ❌ Over-Engineered

```typescript
// Building a feature flag system for one flag
class FeatureFlags {
  private flags: Map<string, boolean>

  constructor() {
    this.flags = new Map()
  }

  register(name: string, enabled: boolean): void {
    this.flags.set(name, enabled)
  }

  isEnabled(name: string): boolean {
    return this.flags.get(name) ?? false
  }

  enable(name: string): void {
    this.flags.set(name, true)
  }

  disable(name: string): void {
    this.flags.set(name, false)
  }
}

export const features = new FeatureFlags()
features.register('newDashboard', false)

// Usage
if (features.isEnabled('newDashboard')) {
  return <NewDashboard />
}
```

**Problems:**
- Complex system for simple boolean
- String-based (typos possible)
- Runtime registration complexity
- Overkill for 1-2 flags

### ✅ Simple Feature Flags

```typescript
// For 1-2 flags, just use constants
export const features = {
  newDashboard: false,
  betaFeatures: true
}

// Usage
if (features.newDashboard) {
  return <NewDashboard />
}
```

**Grow when needed:**

```typescript
// For 5+ flags, use an env-based system
export const features = {
  newDashboard: process.env.FEATURE_NEW_DASHBOARD === 'true',
  betaFeatures: process.env.FEATURE_BETA === 'true',
  darkMode: process.env.FEATURE_DARK_MODE === 'true',
  // ...
}
```

**For complex needs, adopt a library** (LaunchDarkly, etc.)

---

## Pattern 6: Data Transformation

### ❌ Over-Complex

```typescript
// Complex pipeline for simple transformation
class UserTransformer {
  transform(userData: any): User {
    return this.pipeline([
      this.validateData,
      this.normalizeFields,
      this.enrichData,
      this.formatOutput
    ], userData)
  }

  private pipeline(
    fns: Array<(data: any) => any>,
    initialData: any
  ): User {
    return fns.reduce((data, fn) => fn.call(this, data), initialData)
  }

  private validateData(data: any): any {
    // validation logic
    return data
  }

  // ... more methods
}
```

**Problems:**
- Complex pipeline for straightforward mapping
- Hard to debug (which step failed?)
- Unnecessary abstraction
- Difficult for teammates to understand

### ✅ Straightforward

```typescript
// Clear and debuggable
function transformUser(apiData: ApiUser): User {
  // Validate at boundary
  const validated = userSchema.parse(apiData)

  // Transform clearly
  return {
    id: validated.id,
    name: `${validated.firstName} ${validated.lastName}`,
    email: validated.email.toLowerCase(),
    isActive: validated.status === 'active',
    createdAt: new Date(validated.created_at)
  }
}
```

---

## Pattern 7: Dependency Injection

### ❌ Over-Engineered DI

```typescript
// Enterprise Java in TypeScript
interface ILogger {
  log(message: string): void
}

interface IUserRepository {
  find(id: string): Promise<User>
}

interface IEmailService {
  send(to: string, subject: string): Promise<void>
}

class UserService {
  constructor(
    private logger: ILogger,
    private repository: IUserRepository,
    private emailService: IEmailService
  ) {}

  async notifyUser(userId: string): Promise<void> {
    this.logger.log(`Notifying user ${userId}`)
    const user = await this.repository.find(userId)
    await this.emailService.send(user.email, 'Hello')
  }
}

// Wiring hell
const logger = new ConsoleLogger()
const repo = new PostgresUserRepository(db)
const email = new SendGridEmailService(config)
const service = new UserService(logger, repo, email)
```

**Problems:**
- Interfaces for single implementations
- Complex wiring
- Over-abstraction for simple app
- Harder to understand flow

### ✅ Simple Imports

```typescript
// Direct dependencies - refactor when you have multiple implementations
import { log } from './logger'
import { findUser } from './database'
import { sendEmail } from './email'

async function notifyUser(userId: string): Promise<void> {
  log(`Notifying user ${userId}`)
  const user = await findUser(userId)
  await sendEmail(user.email, 'Hello')
}
```

**When to use DI?** When you have 2+ real implementations:
- Testing (mock vs real)
- Multiple backends (Postgres vs MySQL)
- Multiple environments (dev vs prod)

---

## Pattern 8: Error Messages

### ❌ Generic

```typescript
throw new Error('Invalid input')
throw new Error('Failed')
throw new Error('Error occurred')
```

**Problems:**
- Useless for debugging
- Can't tell what went wrong
- Can't tell where it failed

### ✅ Specific

```typescript
throw new Error(`User ${userId} not found`)
throw new Error(`Invalid email format: ${email}`)
throw new Error(`Price must be positive, got: ${price}`)
throw new Error(`API request failed: ${response.status} ${response.statusText}`)
```

**Benefits:**
- Immediately know what failed
- Context for debugging
- Helpful for users/support

---

## Pattern 9: Comments

### ❌ Useless

```typescript
// Get the user
const user = await getUser()

// Check if user is active
if (user.isActive) {
  // Send email
  await sendEmail(user.email)
}
```

**Problems:**
- Comments just repeat code
- No additional information
- Noise

### ✅ Explain Why

```typescript
// User must be active to receive promotional emails per GDPR requirements
if (user.isActive) {
  await sendEmail(user.email)
}

// Why: Retry 3 times because payment provider has ~2% false failures
const payment = await retryPayment(charge, { attempts: 3 })

// Why: Batch size of 100 is sweet spot per load testing (2024-03-15)
const batches = chunk(items, 100)
```

---

## Key Takeaways

1. **Start simple** - Add complexity only when proven necessary
2. **Abstract at third use** - Not before
3. **Trust types** - Validate boundaries only
4. **Delete unused code** - Don't keep "just in case"
5. **Use built-ins** - Don't wrap for no reason
6. **Explain decisions** - Comment the why
7. **Fail clearly** - Specific error messages
8. **Grow gradually** - Simple → Complex as needed

Remember: **Three lines of duplication is better than one line of bad abstraction.**

The best code is code you don't write.
