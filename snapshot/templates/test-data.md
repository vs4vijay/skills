# Test Data Template

This template provides guidance for generating realistic, comprehensive test data for various test scenarios.

---

## Test Data Principles

### Good Test Data

✅ **Realistic**: Mimics real-world data
✅ **Diverse**: Covers common and edge cases
✅ **Consistent**: Same input yields same result
✅ **Reproducible**: Can be recreated easily
✅ **Privacy-safe**: No real PII or sensitive data

### Bad Test Data

❌ **Generic**: "test@test.com", "password123", "User 1"
❌ **Incomplete**: Only happy path data, no edge cases
❌ **Real data**: Using production data (privacy/security risk)
❌ **Brittle**: Breaks when data changes

---

## User Data

### Valid User Data

#### Email Addresses
```
Standard:
- user@example.com
- john.doe@example.com
- jane_smith@example.com

Plus addressing (email filtering):
- user+test@example.com
- user+tag123@example.com

Subdomains:
- user@mail.example.com
- admin@support.example.co.uk

International:
- user@例え.jp (Japanese domain)
- test@münchen.de (German with umlaut)
- user@тест.рф (Cyrillic)

Edge cases (valid but unusual):
- "user.name"@example.com (quoted local part)
- user+tag@sub.domain.example.co.uk (long subdomain)
- a@b.co (very short)
- verylongemailaddress@verylongdomainname.example.com
```

#### Invalid Email Addresses
```
Missing @:
- userexample.com
- user.example.com

Double @@:
- user@@example.com

Invalid characters:
- user @example.com (space)
- user@exam ple.com (space in domain)
- user@.example.com (starts with dot)
- user@example..com (double dot)

Missing parts:
- @example.com (no local part)
- user@ (no domain)
- user (no @ or domain)

Invalid TLD:
- user@example (no TLD - though technically valid in some systems)
```

### Passwords

#### Valid Passwords (Strong)
```
Meets common requirements (8+ chars, upper, lower, number, special):
- SecurePass123!
- MyP@ssw0rd2024
- Tr0ub4dor&3
- C0mpl3x!P@ssw0rd

With Unicode:
- Pássw0rd$2024 (Portuguese)
- Парол€789 (Cyrillic + Euro symbol)

Maximum length (if limit is 128):
- [string of 128 characters]
```

#### Invalid/Weak Passwords
```
Too short (if min is 8):
- pass
- 1234567

No uppercase:
- password123!

No lowercase:
- PASSWORD123!

No numbers:
- PasswordABC!

No special chars:
- Password123

Common passwords:
- password
- 123456
- qwerty
- admin

Empty:
- "" (empty string)
- "   " (only spaces)
```

### Names

#### Valid Names
```
Standard:
- John Doe
- Jane Smith
- Robert Johnson

With hyphens:
- Mary-Anne Williams
- Jean-Claude Van Damme

With apostrophes:
- O'Brien
- D'Angelo

Single name (mononym):
- Madonna
- Prince
- Cher

International:
- José García (Spanish)
- François Müller (French/German)
- 王芳 (Chinese)
- محمد (Arabic)
- Σωκράτης (Greek)
- Владимир (Russian)

With suffixes:
- John Doe Jr.
- Jane Smith III
- Dr. Robert Johnson

Long names:
- [First name with 50+ characters]
- [Last name with 50+ characters]
```

#### Invalid Names
```
Numbers:
- John123
- 12345

Special characters (if not allowed):
- John@Doe
- Jane<Smith>
- Robert; DROP TABLE users;--

Empty:
- "" (empty string)

Only spaces:
- "   "

Script injection:
- <script>alert('xss')</script>
- '; DROP TABLE users;--
```

### Phone Numbers

#### Valid Phone Numbers
```
US formats:
- +1-555-123-4567
- (555) 123-4567
- 555-123-4567
- 5551234567 (no formatting)
- +1 555 123 4567

International:
- +44 20 7946 0958 (UK)
- +33 1 42 86 82 00 (France)
- +81 3-1234-5678 (Japan)
- +61 2 1234 5678 (Australia)
- +91 22 1234 5678 (India)

Edge cases:
- +1-555-0100 (valid, often used in examples)
- 0000000000 (all zeros - valid format but fake)
```

#### Invalid Phone Numbers
```
Too short:
- 123
- 555-12

Too long:
- 12345678901234567890

Invalid characters:
- 555-CALL-NOW
- (555) 123-ABCD

Invalid country code:
- +999 555 1234

Empty:
- ""
```

### Addresses

#### Valid Addresses
```
US addresses:
Street: 123 Main Street
City: Springfield
State: IL
ZIP: 62701
Country: United States

International:
Street: 10 Downing Street
City: London
Postal Code: SW1A 2AA
Country: United Kingdom

Edge cases:
- Apartment: 123 Main St, Apt 4B
- PO Box: PO Box 789
- Rural Route: RR 1 Box 23
- Long street name: [50+ characters]
- Unicode: 王府井大街 (Beijing street name)
```

#### Invalid Addresses
```
Empty fields:
- All fields empty
- Missing required field (e.g., ZIP code)

Invalid ZIP code:
- ABCDE (letters in US ZIP)
- 1234 (too short)
- 123456789 (too long)

Script injection:
- <script>alert('xss')</script> in any field
```

---

## Numeric Data

### Valid Numbers

#### Integers
```
Zero: 0
Positive: 1, 42, 100, 9999
Negative: -1, -42, -100
Minimum (if range specified): 1
Maximum (if range specified): 100
Large numbers: 2147483647 (int32 max)
Very large: 9223372036854775807 (int64 max)
```

#### Decimals/Floats
```
Standard: 3.14, 99.99, 0.01
Many decimal places: 3.141592653589793
Scientific notation: 1.23e10, 5.67e-8
Edge: 0.0, -0.0
```

### Invalid Numbers

```
Letters: abc, 12abc, abc12
Special chars: $100, 50%, 3.14.15
Empty: ""
Multiple dots: 3..14
Overflow: 999999999999999999999999
```

### Boundary Values

```
If range is 1-100:
- Below min: 0, -1
- Minimum: 1
- Just above min: 2
- Mid-range: 50
- Just below max: 99
- Maximum: 100
- Above max: 101, 1000

If range is 0-N:
- Minimum: 0
- Maximum: N
- Just beyond: N+1
```

---

## Date and Time Data

### Valid Dates

```
Standard formats:
- 2024-01-15 (ISO 8601)
- 01/15/2024 (US format)
- 15/01/2024 (European format)
- January 15, 2024

Edge cases:
- Leap year: 2024-02-29
- End of month: 2024-01-31
- First day: 2024-01-01
- Last day: 2024-12-31

Timestamps:
- 2024-01-15T14:30:00Z (ISO 8601 with time)
- 2024-01-15T14:30:00-05:00 (with timezone offset)

Unix timestamps:
- 1705329000 (seconds since epoch)

Relative:
- Today, Tomorrow, Yesterday
- In 7 days, 30 days ago
```

### Invalid Dates

```
Invalid formats:
- 2024-13-01 (month 13)
- 2024-02-30 (Feb 30)
- 2024-04-31 (April 31)
- 2023-02-29 (not a leap year)

Invalid strings:
- "not a date"
- "2024-Jan-15"
- "15-2024-01"

Empty:
- ""
- null

Future dates (if not allowed):
- 2099-01-01
- Tomorrow (if only past dates allowed)

Past dates (if not allowed):
- 1900-01-01
- Yesterday (if only future dates allowed)
```

---

## File Upload Data

### Valid Files

```
Documents:
- file.pdf (5 MB)
- document.docx (2 MB)
- spreadsheet.xlsx (1 MB)
- presentation.pptx (10 MB)

Images:
- photo.jpg (500 KB)
- image.png (1 MB)
- graphic.gif (200 KB)
- logo.svg (50 KB)

Text:
- notes.txt (10 KB)
- data.csv (500 KB)
- config.json (5 KB)

Edge cases:
- Very small: tiny.txt (1 byte)
- Max allowed: file.pdf (49.9 MB if limit is 50 MB)
- Unicode filename: 文件.pdf
- Spaces in name: my file.pdf
- Special chars: file-v2.1_final.pdf
```

### Invalid Files

```
Unsupported types (if only docs allowed):
- virus.exe
- script.sh
- app.dmg
- archive.zip

Too large:
- huge.pdf (51 MB if limit is 50 MB)
- massive.mp4 (1 GB)

Invalid names:
- .pdf (no name, just extension)
- file (no extension)
- <script>.pdf (HTML in filename)
- ../../etc/passwd (path traversal)

Corrupted files:
- Empty file (0 bytes)
- Truncated PDF
- Invalid image (not actually an image)

Security:
- malware.exe (test with EICAR test file)
- file.pdf.exe (double extension)
```

---

## Text Input Data

### Valid Text

#### Short Text (Name, Title, etc.)
```
Standard:
- "Product Name"
- "My Blog Post Title"

With numbers:
- "Project 2024"
- "Version 2.0"

With punctuation:
- "Hello, World!"
- "What's up?"

Unicode:
- "Café Münchner"
- "东京 タワー"
- "مرحبا"

Maximum length:
- [String of max allowed length, e.g., 255 chars]
```

#### Long Text (Description, Comment, etc.)
```
Standard:
- Multiple sentences
- Multiple paragraphs

With formatting:
- Line breaks
- Tabs
- Multiple spaces

Maximum length:
- [String of max allowed length, e.g., 5000 chars]
```

### Invalid Text

```
Too short (if min length is 10):
- "Short"
- "Hi"

Too long (if max length is 255):
- [String of 256+ characters]

Script injection:
- <script>alert('xss')</script>
- <img src=x onerror=alert(1)>
- javascript:alert(1)

SQL injection:
- ' OR '1'='1
- '; DROP TABLE users;--
- ' UNION SELECT password FROM users--

Empty:
- ""
- "   " (only whitespace)

Null bytes:
- "text\x00more text"
```

---

## JSON Data

### Valid JSON

```json
{
  "id": 123,
  "name": "John Doe",
  "email": "john@example.com",
  "age": 30,
  "active": true,
  "tags": ["user", "premium"],
  "metadata": {
    "created": "2024-01-15T10:00:00Z",
    "updated": null
  }
}
```

### Invalid JSON

```
Syntax errors:
- { "name": "John" (missing closing brace)
- { "name": John } (unquoted string value)
- { 'name': 'John' } (single quotes)
- { "name": "John", } (trailing comma)

Type mismatch:
- { "age": "thirty" } (string instead of number)
- { "active": "true" } (string instead of boolean)

Missing required fields:
- { "name": "John" } (if "email" is required)

Extra fields (if strict validation):
- { "name": "John", "unexpected": "value" }

Empty:
- {} (empty object - valid JSON but may be invalid for schema)
- null
```

---

## URL Data

### Valid URLs

```
Standard:
- https://example.com
- http://example.com
- https://www.example.com/path/to/page

With query params:
- https://example.com/search?q=test&sort=date

With anchors:
- https://example.com/page#section

With port:
- https://example.com:8080/api

Localhost:
- http://localhost:3000
- http://127.0.0.1:8080

International:
- https://例え.jp
- https://münchen.de

With auth (if supported):
- https://user:pass@example.com

Edge cases:
- https://example.com/path%20with%20spaces (encoded)
- https://example.com/path?param=value1&param=value2 (duplicate param)
```

### Invalid URLs

```
Missing protocol:
- example.com
- www.example.com

Invalid protocol:
- ftp://example.com (if only http/https allowed)
- javascript:alert(1)

Malformed:
- https://
- https://example
- https://exam ple.com (space)

Script injection:
- javascript:alert(1)
- data:text/html,<script>alert(1)</script>

Empty:
- ""
```

---

## API Request Data

### Valid API Requests

#### POST Request (Create User)
```json
{
  "email": "newuser@example.com",
  "password": "SecurePass123!",
  "name": "New User",
  "age": 25,
  "newsletter": true
}
```

#### PATCH Request (Update User)
```json
{
  "name": "Updated Name",
  "age": 26
}
```

#### Query Parameters
```
?page=1&limit=20&sort=name&order=asc
?search=laptop&category=electronics&minPrice=100&maxPrice=500
```

### Invalid API Requests

```json
Missing required field:
{
  "password": "SecurePass123!",
  "name": "New User"
  // Missing "email"
}

Wrong data type:
{
  "email": "newuser@example.com",
  "age": "twenty-five"  // Should be number
}

Extra fields (if strict):
{
  "email": "newuser@example.com",
  "password": "SecurePass123!",
  "unexpected_field": "value"
}

Invalid values:
{
  "email": "notanemail",
  "password": "123",  // Too weak
  "age": -5  // Negative age
}
```

---

## Database Test Data

### User Table Test Data

```sql
-- Valid users
INSERT INTO users (id, email, password_hash, name, role, active) VALUES
(1, 'admin@example.com', '$2a$...', 'Admin User', 'admin', true),
(2, 'user@example.com', '$2a$...', 'Regular User', 'user', true),
(3, 'premium@example.com', '$2a$...', 'Premium User', 'premium', true),
(4, 'inactive@example.com', '$2a$...', 'Inactive User', 'user', false);

-- Edge cases
INSERT INTO users (id, email, password_hash, name, role, active) VALUES
(5, 'josé@example.com', '$2a$...', 'José García', 'user', true),  -- Unicode
(6, 'user+test@example.com', '$2a$...', 'Test User', 'user', true),  -- Plus addressing
(7, 'a@b.co', '$2a$...', 'Short Email', 'user', true);  -- Short email

-- Boundary cases
INSERT INTO users (id, email, password_hash, name, role, active) VALUES
(8, 'user@example.com', '$2a$...', 'Very Long Name That Is Exactly 255 Characters...', 'user', true);
```

### Product Table Test Data

```sql
-- Valid products
INSERT INTO products (id, name, price, stock, category) VALUES
(1, 'Laptop', 999.99, 50, 'Electronics'),
(2, 'Mouse', 29.99, 200, 'Electronics'),
(3, 'Desk Chair', 199.99, 30, 'Furniture');

-- Edge cases
INSERT INTO products (id, name, price, stock, category) VALUES
(4, 'Clearance Item', 0.01, 5, 'Sale'),  -- Very low price
(5, 'Out of Stock', 49.99, 0, 'Electronics'),  -- Zero stock
(6, 'High-End Laptop', 4999.99, 2, 'Electronics');  -- High price, low stock
```

---

## Security Test Data (Attack Payloads)

### XSS (Cross-Site Scripting)

```
Basic:
- <script>alert('xss')</script>
- <img src=x onerror=alert(1)>
- <svg onload=alert(1)>

Encoded:
- %3Cscript%3Ealert('xss')%3C/script%3E
- &#60;script&#62;alert('xss')&#60;/script&#62;

Obfuscated:
- <ScRiPt>alert('xss')</sCrIpT>
- <img src="javascript:alert(1)">

Event handlers:
- <div onmouseover="alert(1)">Hover me</div>
- <input onfocus="alert(1)" autofocus>
```

### SQL Injection

```
Basic:
- ' OR '1'='1
- '; DROP TABLE users;--
- ' UNION SELECT password FROM users--

Blind SQL injection:
- ' AND 1=1--
- ' AND 1=2--
- ' AND SLEEP(5)--

Second-order injection:
- admin'-- (stored, then executed later)
```

### Command Injection

```
Basic:
- ; ls
- | cat /etc/passwd
- && whoami

Piped:
- $(whoami)
- `whoami`
- ;cat /etc/passwd
```

### Path Traversal

```
Basic:
- ../../etc/passwd
- ..\..\windows\system32\config\sam

Encoded:
- %2e%2e%2f%2e%2e%2fetc%2fpasswd
- ..%252f..%252fetc%252fpasswd

Null byte:
- ../../etc/passwd%00
```

### LDAP Injection

```
- *
- *)(uid=*))(|(uid=*
- admin)(&(password=*))
```

---

## Test Data Management

### Data Setup

```bash
# Before each test
- Reset database to known state
- Seed with test data
- Clear caches
- Reset file uploads
```

### Data Cleanup

```bash
# After each test
- Delete test files
- Clear test users (if created during test)
- Reset counters/sequences
- Clear logs
```

### Data Isolation

```
- Use separate test database
- Use test-specific prefixes (test_user_1, test_product_1)
- Don't use production data (privacy/security risk)
- Use factories/fixtures for reproducibility
```

---

## Test Data Generation Tools

### Faker Libraries

```python
# Python - Faker
from faker import Faker
fake = Faker()

fake.name()  # "John Doe"
fake.email()  # "john@example.com"
fake.address()  # "123 Main St, Springfield, IL"
fake.date()  # "2024-01-15"
```

```javascript
// JavaScript - Faker
import { faker } from '@faker-js/faker';

faker.person.fullName();  // "John Doe"
faker.internet.email();  // "john@example.com"
faker.location.city();  // "Springfield"
```

### Test Data Factories

```python
# Python - Factory Boy
class UserFactory(factory.Factory):
    class Meta:
        model = User

    email = factory.Faker('email')
    name = factory.Faker('name')
    password = 'TestPass123!'

# Usage
user = UserFactory()
```

---

**Template Usage Tips**:
- Use realistic data that mimics production
- Cover edge cases (boundary values, special characters)
- Include both valid and invalid data
- Document data setup and teardown
- Use data factories for reproducibility
- Never use real PII or production data in tests
