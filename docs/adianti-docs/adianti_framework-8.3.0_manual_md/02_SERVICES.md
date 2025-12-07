# 02 - SERVICES
## Backend Services & API Endpoints

---

## AdiantiAutocompleteService

**Purpose**: Backend search/autocomplete for form widgets

**Type**: Service Class

### Methods

#### public static function onSearch($param = null)
Search by the given word inside a model. Returns matching records for autocomplete widgets.

**Parameters:**
- `$param` (array, optional): HTTP parameters including search term

**Returns:** (JSON) Array of matching records with id and text properties

**Typical Usage in Form:**
```html
<field name="user_id" widget="autocomplete">
  <model>User</model>
  <key>id</key>
  <value>name</value>
  <search>name</search>
</field>
```

**Response Format:**
```json
{
  "results": [
    {"id": 1, "text": "John Doe"},
    {"id": 2, "text": "Jane Smith"}
  ]
}
```

---

## AdiantiMultiSearchService

**Purpose**: Advanced search across multiple fields and models

**Type**: Service Class

### Methods

#### public static function onSearch($param = null)
Search by the given word inside a model. More powerful than autocomplete - searches multiple fields simultaneously.

**Parameters:**
- `$param` (array, optional): HTTP parameters
  - `search`: Search term
  - `model`: Model class to search
  - `fields`: Fields to search in

**Returns:** (JSON) Array of matching records

**Response Format:**
```json
{
  "results": [
    {"id": 1, "name": "John Doe", "email": "john@example.com"},
    {"id": 2, "name": "Jane Smith", "email": "jane@example.com"}
  ],
  "total": 2
}
```

---

## AdiantiRecordService

**Purpose**: RESTful service for CRUD operations on records

**Type**: Service Class

### Methods

#### public function load($param)
Find and return a single Active Record object.

**Parameters:**
- `$param` (array): HTTP parameter containing record ID
  - Expected: `id` parameter in GET/POST

**Returns:** (JSON) Single record object

**Response Format:**
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com",
  "created_at": "2024-01-15"
}
```

#### public function store($param)
Store/persist object(s) into the database. Handles both create and update.

**Parameters:**
- `$param` (array): HTTP parameters containing record data

**Returns:** (JSON) Stored record with ID

**Request Format:**
```json
{
  "id": null,
  "name": "John Doe",
  "email": "john@example.com"
}
```

**Response:**
```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com",
  "message": "Record saved successfully"
}
```

#### public function delete($param)
Delete an Active Record object from the database.

**Parameters:**
- `$param` (array): HTTP parameter containing record ID

**Returns:** (JSON) Confirmation message

**Response:**
```json
{
  "id": 1,
  "message": "Record deleted successfully"
}
```

#### public function loadAll($param)
List all Active Records with optional filtering and pagination.

**Parameters:**
- `$param` (array): HTTP parameters
  - `page`: Page number (default 1)
  - `rows`: Rows per page
  - `filter`: Filter expression
  - `sort`: Sort field
  - `order`: Sort order (asc/desc)

**Returns:** (JSON) Array of records with pagination info

**Response Format:**
```json
{
  "records": [
    {"id": 1, "name": "John Doe"},
    {"id": 2, "name": "Jane Smith"}
  ],
  "total": 150,
  "page": 1,
  "pages": 15
}
```

#### public function deleteAll($param)
Delete multiple Active Records matching filter criteria.

**Parameters:**
- `$param` (array): HTTP parameters with filter expression

**Returns:** (JSON) Deletion confirmation with count

**Response:**
```json
{
  "deleted": 5,
  "message": "5 records deleted successfully"
}
```

#### public function countAll($param)
Get count of records matching filter criteria. Used for pagination info.

**Parameters:**
- `$param` (array): HTTP parameters with optional filter

**Returns:** (JSON) Count result

**Response:**
```json
{
  "count": 150
}
```

#### public function handle($param)
Main handler that dispatches requests to appropriate method based on action.

**Parameters:**
- `$param` (array): Combined GET and POST parameters

This method determines which CRUD operation to perform:
- load: fetch single record
- store: save record
- delete: remove record
- loadAll: list records
- deleteAll: remove multiple
- countAll: get count

---

## AdiantiUploaderService

**Purpose**: Handle file uploads with validation and storage

**Type**: Service Class

### Methods

Used for processing file uploads from HTML file input fields. Handles:
- File validation (type, size)
- Directory creation
- File storage
- Return of file path/URL

**Typical Form Integration:**
```php
class MyForm extends TPage {
    private $form;
    
    public function __construct() {
        parent::__construct();
        $this->form = new TForm('myform');
        
        $file = new TFile('document');
        $file->setUploadClass('AdiantiUploaderService');
        $this->form->addField($file);
    }
}
```

**Storage:**
- Files are typically stored in `app/documents/` or similar
- Return values include relative file paths
- Can be stored in database or filesystem

---

## AdiantiHttpClient

**Purpose**: Make HTTP requests to external APIs and services

**Type**: Static Helper Class

### Methods

#### public static function request($url, $method = 'POST', $params = [], $authorization = null, $headers = [], $assoc = false)
Execute an HTTP request to an external service.

**Parameters:**
- `$url` (string): Full URL to request
- `$method` (string): HTTP method - 'POST', 'GET', 'PUT', 'DELETE' (default: 'POST')
- `$params` (array): Request body/parameters
- `$authorization` (string, optional): Authorization header value (e.g., "Bearer token")
- `$headers` (array, optional): Additional HTTP headers
- `$assoc` (boolean): Return associative array instead of object (default: false)

**Returns:** (object|array) Parsed JSON response

**Usage Examples:**

```php
// GET request
$response = AdiantiHttpClient::request(
    'https://api.example.com/users',
    'GET'
);

// POST with JSON
$response = AdiantiHttpClient::request(
    'https://api.example.com/users',
    'POST',
    ['name' => 'John', 'email' => 'john@example.com'],
    'Bearer token123'
);

// With custom headers
$response = AdiantiHttpClient::request(
    'https://api.example.com/data',
    'GET',
    [],
    null,
    ['X-Custom-Header' => 'value']
);

// Get associative array response
$data = AdiantiHttpClient::request(
    'https://api.example.com/data',
    'GET',
    [],
    null,
    [],
    true  // associative array
);
```

**Response Format:**
If JSON response, returns parsed object/array.

```json
{
  "id": 1,
  "name": "John Doe",
  "success": true
}
```

---

## Service Integration Pattern

### Typical Service Usage Flow

```php
// In a controller method
public function onSave() {
    try {
        // Get form data
        $data = $this->form->getData();
        
        // Use RecordService to save
        $service = new AdiantiRecordService();
        $result = $service->store((array)$data);
        
        // Feedback to user
        new TMessage('info', 'Saved successfully');
    } catch (Exception $e) {
        new TMessage('error', $e->getMessage());
    }
}
```

### Chaining Service Calls

```php
public function processOrder($orderId) {
    // Load order
    $service = new AdiantiRecordService();
    $order = $service->load(['id' => $orderId]);
    
    // Call external payment API
    $payment = AdiantiHttpClient::request(
        'https://payment-api.com/charge',
        'POST',
        ['amount' => $order->total, 'order_id' => $orderId],
        'Bearer ' . $paymentToken
    );
    
    // Update order status
    $order->payment_status = $payment->status;
    $order->save();
}
```

---

## Related Documentation
- See 04_FORM_TRAITS.md for form integration
- See 03_DATABASE_TRAITS.md for database operations
- See 01_CORE_FOUNDATION.md for application setup
