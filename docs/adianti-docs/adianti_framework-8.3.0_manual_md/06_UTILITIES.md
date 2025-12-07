# 06 - UTILITIES
## Helper Functions & Utility Classes

---

## AdiantiHelpers

**Purpose**: Register and provide global helper functions for common tasks

**Type**: Static Helper Class

### Methods

#### public static function register()
Register all global helpers. Call during application bootstrap.

**Usage:**
```php
// In application bootstrap
AdiantiHelpers::register();

// Now helpers are globally available
a_dump($variable, 'Debug Title');
```

#### function a_dump($content, $title = null)
Global helper for debug output. Similar to var_dump() but formatted.

**Parameters:**
- `$content` (mixed): Variable to dump
- `$title` (string, optional): Title for output

**Usage:**
```php
a_dump($user->toArray(), 'User Data');
a_dump($results);
```

---

## AdiantiClassMap

**Purpose**: Register and manage framework class paths

**Type**: Static Helper Class

### Methods

#### public static function getMap()
Get the complete class map (all framework classes and their paths).

**Returns:** (array) Associative array of className => path

**Usage:**
```php
$classMap = AdiantiClassMap::getMap();
// Returns: ['User' => 'app/models/User.php', ...]
```

#### public static function getAllowedClasses()
Get list of classes allowed to be directly executed (security).

**Returns:** (array) List of allowed class names

**Usage:**
```php
$allowed = AdiantiClassMap::getAllowedClasses();
// These are the only classes that can be called via HTTP requests
```

#### public static function getInternalClasses()
Get list of internal Adianti framework classes.

**Returns:** (array) Framework class names

#### public static function getAliases()
Get class aliases for backward compatibility.

**Returns:** (array) Old name => new name mappings

---

## AdiantiStringConversion

**Purpose**: Convert strings between different cases and formats

**Type**: Utility Class

### Common Conversions

**Camel Case to Snake Case:**
```php
AdiantiStringConversion::toSnakeCase('userName');  // user_name
```

**Snake Case to Camel Case:**
```php
AdiantiStringConversion::toCamelCase('user_name');  // userName
```

**Pascal Case:**
```php
AdiantiStringConversion::toPascalCase('user_name');  // UserName
```

---

## AdiantiTemplateHandler

**Purpose**: Handle and process HTML templates

**Type**: Service Class

### Common Usage

**Loading Templates:**
```php
$template = new AdiantiTemplateHandler();
$content = $template->load('app/templates/layout.html');
```

**Replacing Variables:**
```php
$content = $template->replace(['name' => 'John', 'email' => 'john@example.com']);
```

**Rendering:**
```php
echo $template->render();
```

---

## AdiantiTemplateParser

**Purpose**: Parse and process template syntax (like Blade or Twig syntax)

**Type**: Service Class

### Template Syntax

**Variable Replacement:**
```html
<p>Hello {{name}}</p>
<p>Email: {email}</p>
```

**Conditional Blocks:**
```html
{{if user.authenticated}}
  <p>Welcome back, {{user.name}}!</p>
{{/if}}
```

**Loop Blocks:**
```html
{{foreach items as item}}
  <li>{{item.name}}</li>
{{/foreach}}
```

### Usage in Code

```php
$parser = new AdiantiTemplateParser('app/templates/email.html');
$html = $parser->parse([
    'user_name' => 'John',
    'order_id' => 123,
    'total' => 99.99,
    'items' => [
        ['name' => 'Product 1', 'price' => 29.99],
        ['name' => 'Product 2', 'price' => 70.00]
    ]
]);

echo $html;
```

---

## Cache Classes

### AdiantiAPC Record Cache

Purpose: Cache database records in APC memory for performance.

**Usage:**
```php
// Enable caching for a model
class User extends TRecord {
    public function __construct($id = null, $cacheable = true) {
        // Enables APC caching if available
        parent::__construct($id, $cacheable);
    }
}

// Access is automatic - transparent to application code
$user = User::find(1);  // Fetched from APC cache if available
```

**Benefits:**
- In-memory caching for frequently accessed records
- Automatic expiration
- Transparent to application code
- Significant performance improvement for read-heavy operations

---

## Translation Utilities

### Using Translator for Multi-language Support

```php
// Set application language
AdiantiCoreTranslator::setLanguage('pt');

// Translate messages
$msg = AdiantiCoreTranslator::translate('Record saved successfully');
// Returns: "Registro salvo com sucesso"

$welcome = AdiantiCoreTranslator::translate('Welcome, {1}!', 'John');
// Returns: "Welcome, John!"
```

### Common Translations

```php
'Record saved successfully' => Translated to active language
'Record deleted successfully' => Translated
'Are you sure?' => Translated
'Please fill in required fields' => Translated
'Invalid format' => Translated
'Access denied' => Translated
```

---

## Application Configuration Helper

### Getting Configuration Values

```php
// Get entire config
$config = AdiantiApplicationConfig::get();

// Access specific values
$debug = $config['debug'] ?? false;
$database = $config['database'] ?? 'default';
$language = $config['language'] ?? 'en';
```

### Setting Configuration

```php
AdiantiApplicationConfig::load([
    'database' => 'production',
    'debug' => false,
    'language' => 'pt',
    'timezone' => 'America/Sao_Paulo'
]);

AdiantiApplicationConfig::apply();
```

---

## Logging & Debugging Helpers

### Debug Output

```php
// Development: Show detailed debug
a_dump($data, 'Variables');

// Log to file
Log::info('User login: ' . $username);
Log::error('Database connection failed');
Log::warning('Slow query detected');
```

### Transaction Debugging

```php
// Enable transaction debugging in lists/collections
protected function enableTransactionDebug() {
    // Shows all SQL queries in logs
}
```

---

## HTTP Query Building

### Building URLs Programmatically

```php
// Build query string
$url = AdiantiCoreApplication::buildHttpQuery(
    'MyApp\\Page\\UserForm',
    'onEdit',
    ['id' => 123]
);
// Returns: class=MyApp%5CPage%5CUserForm&method=onEdit&id=123

// Use in template
<a href="?{$url}">Edit User</a>
```

---

## File Upload Helpers

### Validating File Uploads

```php
$file = $_FILES['upload'];

if ($file['error'] !== UPLOAD_ERR_OK) {
    throw new Exception('Upload failed: ' . $file['error']);
}

// Check file type
$allowed = ['pdf', 'doc', 'docx'];
$ext = pathinfo($file['name'], PATHINFO_EXTENSION);

if (!in_array(strtolower($ext), $allowed)) {
    throw new Exception('File type not allowed');
}

// Check size (max 5MB)
if ($file['size'] > 5 * 1024 * 1024) {
    throw new Exception('File too large');
}
```

### Safe File Storage

```php
$target_path = 'app/documents/uploads/';

// Create directory if needed
if (!is_dir($target_path)) {
    mkdir($target_path, 0755, true);
}

// Generate safe filename
$filename = uniqid() . '_' . basename($file['name']);
$target_file = $target_path . $filename;

// Move file
if (move_uploaded_file($file['tmp_name'], $target_file)) {
    // Save path to database
    $object->document_path = $target_file;
    $object->save();
} else {
    throw new Exception('Failed to save file');
}
```

---

## Error Handling Utilities

### Exception Handling Pattern

```php
try {
    $user = User::find($id);
    
    if (!$user) {
        throw new Exception('User not found');
    }
    
    $user->update($data);
    $user->save();
    
    new TMessage('info', 'User updated successfully');
    
} catch (Exception $e) {
    // Log error
    Log::error($e->getMessage());
    
    // Show user-friendly message
    new TMessage('error', 'Failed to update user: ' . $e->getMessage());
}
```

### Validation Utilities

```php
// Email validation
if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    throw new Exception('Invalid email format');
}

// Required fields
$required = ['name', 'email', 'phone'];
foreach ($required as $field) {
    if (empty($data->$field)) {
        throw new Exception($field . ' is required');
    }
}

// String length
if (strlen($data->name) < 3) {
    throw new Exception('Name must be at least 3 characters');
}

// Numeric range
if ($data->price < 0 || $data->price > 999999) {
    throw new Exception('Invalid price');
}
```

---

## Performance Optimization Helpers

### Query Optimization

```php
// Use criteria to limit results
$criteria = new TCriteria();
$criteria->setLimit(10);
$criteria->setOrder('created_at', 'DESC');

$items = Item::find([], null, $criteria);
```

### Caching

```php
// Cache records in memory
class Product extends TRecord {
    protected static $tableName = 'products';
    
    // Automatic APC caching enabled
}

// Beneficial for frequently accessed data
```

### Lazy Loading

```php
// Only load what you need
$columns = ['id', 'name', 'email'];
$criteria = new TCriteria();
$criteria->setProperty('selects', $columns);

$users = User::find([], null, $criteria);
```

---

## Useful Constants

```php
// Framework paths
APP_PATH = 'app/'
APP_ROOT = root directory

// Expression operators
TExpression::AND_OPERATOR = 'AND'
TExpression::OR_OPERATOR = 'OR'

// HTTP methods
'GET', 'POST', 'PUT', 'DELETE'

// Filter operators
'=', '!=', '>', '<', '>=', '<=', 'like', 'ilike', 'in', 'between'
```

---

## Quick Reference

### Common Utility Patterns

**Check if Class Loaded:**
```php
if (AdiantiApplicationLoader::isLoadedClass('User')) {
    // Class is already loaded
}
```

**Get Request Header:**
```php
$headers = AdiantiCoreApplication::getHeaders();
$auth = $headers['Authorization'] ?? null;
```

**Make External API Call:**
```php
$response = AdiantiHttpClient::request(
    'https://api.example.com/endpoint',
    'POST',
    ['data' => 'value'],
    'Bearer token123'
);
```

**Translate Message:**
```php
$message = AdiantiCoreTranslator::translate('Success message');
```

**Debug Output:**
```php
a_dump($variable, 'Label');
```

---

## Related Documentation
- See 01_CORE_FOUNDATION.md for core framework setup
- See 02_SERVICES.md for service usage
- See 03_DATABASE_TRAITS.md for database helpers
