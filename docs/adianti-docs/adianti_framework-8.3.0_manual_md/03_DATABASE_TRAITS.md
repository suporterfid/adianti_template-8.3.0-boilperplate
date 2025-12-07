# 03 - DATABASE TRAITS
## Database Operations & ORM Support

---

## AdiantiDatabaseWidgetTrait

**Purpose**: Populate widgets with database values for dropdowns, selects, and autocompletes

**Type**: Trait (for composition)

### Methods

#### public static function getItemsFromModel($database, $model, $key, $value, $ordercolumn = NULL, ?TCriteria $criteria = NULL)
Get key-value pairs from database model to populate widget items.

**Parameters:**
- `$database` (string): Database connection name
- `$model` (string): Model class name
- `$key` (string): Field name for option key/value
- `$value` (string): Field name for option display text
- `$ordercolumn` (string, optional): Field to order results by
- `$criteria` (TCriteria, optional): Filter criteria for results

**Returns:** (array) Associative array of key => value pairs

**Usage Example:**
```php
use Adianti\Database\AdiantiDatabaseWidgetTrait;

// In a form class
$items = AdiantiDatabaseWidgetTrait::getItemsFromModel(
    'default',  // database connection
    'User',     // model class
    'id',       // key field
    'name',     // display field
    'name',     // order by
    null        // no filter
);
// Returns: [1 => 'John Doe', 2 => 'Jane Smith', ...]

// Add to select widget
$select = new TSelect('user_id');
$select->addItems($items);
```

**With Filtering:**
```php
use Adianti\Database\TCriteria;
use Adianti\Database\TFilter;

$criteria = new TCriteria();
$criteria->add(new TFilter('status', '=', 'active'));

$items = AdiantiDatabaseWidgetTrait::getItemsFromModel(
    'default',
    'User',
    'id',
    'name',
    'name',
    $criteria
);
```

#### public static function getObjectsFromModel($database, $model, $key, $ordercolumn = NULL, ?TCriteria $criteria = NULL)
Get full objects from database model instead of just key-value pairs.

**Parameters:**
- `$database` (string): Database connection name
- `$model` (string): Model class name
- `$key` (string): Primary key field
- `$ordercolumn` (string, optional): Field to order results by
- `$criteria` (TCriteria, optional): Filter criteria

**Returns:** (array) Array of model objects

**Usage Example:**
```php
$users = AdiantiDatabaseWidgetTrait::getObjectsFromModel(
    'default',
    'User',
    'id',
    'name'
);

foreach ($users as $user) {
    echo $user->name . ' - ' . $user->email;
}
```

---

## AdiantiFileSaveTrait

**Purpose**: Save files from form submissions to filesystem or database

**Type**: Trait (for composition)

### Methods

#### public function saveFile($object, $data, $input_name, $target_path)
Save a single file from form upload to filesystem.

**Parameters:**
- `$object` (ActiveRecord): The model object to attach file path to
- `$data` (array): Form data from submission (usually `$this->form->getData()`)
- `$input_name` (string): HTML input field name
- `$target_path` (string): Filesystem path to save file (e.g., 'app/documents/')

**Returns:** (string) Saved file path

**Usage Example:**
```php
use Adianti\Database\AdiantiFileSaveTrait;

class UserForm extends TPage {
    use AdiantiFileSaveTrait;
    
    public function onSave() {
        $data = $this->form->getData();
        $user = new User();
        $user->name = $data->name;
        
        // Save uploaded file
        $filepath = $this->saveFile(
            $user,
            $data,
            'avatar',  // input field name
            'app/documents/avatars/'
        );
        
        $user->avatar_path = $filepath;
        $user->save();
    }
}
```

#### public function saveFiles($object, $data, $input_name, $target_path, $model_files, $file_field, $foreign_key)
Save multiple files from single input to filesystem and database relation.

**Parameters:**
- `$object` (ActiveRecord): Parent model object
- `$data` (array): Form data
- `$input_name` (string): HTML input field name (for multiple files)
- `$target_path` (string): Directory to save files
- `$model_files` (string): Related model class for file records
- `$file_field` (string): Field name in related model that stores file path
- `$foreign_key` (string): Foreign key field linking to parent object

**Usage Example:**
```php
// For a document with multiple attachments
$this->saveFiles(
    $document,
    $data,
    'attachments',  // input field
    'app/documents/attachments/',
    'DocumentAttachment',  // related model
    'file_path',    // field in DocumentAttachment
    'document_id'   // foreign key
);
```

#### public function saveFilesByComma($object, $data, $input_name, $target_path)
Save multiple files from comma-separated input to filesystem.

**Parameters:**
- `$object` (ActiveRecord): Model object
- `$data` (array): Form data
- `$input_name` (string): HTML input field name
- `$target_path` (string): Directory path

**Usage Example:**
```php
$this->saveFilesByComma(
    $product,
    $data,
    'images',  // comma-separated file names
    'app/images/products/'
);
```

#### public function saveBinaryFile($object, $data, $attr_file, $attr_file_name)
Save file as binary data directly into database (BLOB).

**Supported Column Types:**
- ORACLE: BLOB
- MYSQL: LONGBLOB
- MSSQL: VARBINARY(MAX)
- POSTGRES: BYTEA

**Parameters:**
- `$object` (ActiveRecord): Model object
- `$data` (array): Form data
- `$attr_file` (string): Input field name (file data)
- `$attr_file_name` (string): Attribute to store filename

**Usage Example:**
```php
$this->saveBinaryFile(
    $document,
    $data,
    'pdf_upload',   // form input
    'filename'      // store filename here
);

// Retrieve: $document->filename gives filename
```

#### public function saveBinaryFiles($object, $data, $attr_file_data, $model_files, $attr_file_name, $file_field, $foreign_key)
Save multiple files as binary data in database with relation table.

**Parameters:**
- `$object` (ActiveRecord): Parent model
- `$data` (array): Form data
- `$attr_file_data` (string): Input field for file data
- `$model_files` (string): Related file storage model
- `$attr_file_name` (string): Field for file names
- `$file_field` (string): Field in model_files for binary data
- `$foreign_key` (string): Foreign key to parent

#### public function loadBinaryFile($object, $attr_file, $attr_file_name)
Retrieve binary file from database and save to temporary location.

**Parameters:**
- `$object` (ActiveRecord): Model object
- `$attr_file` (string): Attribute containing binary data
- `$attr_file_name` (string): Attribute containing filename

**Returns:** (string) Path to temporary file

**Usage Example:**
```php
$tmpPath = $this->loadBinaryFile($document, 'pdf_data', 'filename');
// Now $tmpPath can be served to user for download
```

#### public function loadBinaryFiles($object, $model_files, $attr_file_name, $file_field, $foreign_key)
Retrieve multiple binary files from database.

**Parameters:**
- `$object` (ActiveRecord): Parent model
- `$model_files` (string): Related file model
- `$attr_file_name` (string): Filename attribute
- `$file_field` (string): Binary data field
- `$foreign_key` (string): Foreign key

**Returns:** (array) Array of temporary file paths

---

## AdiantiMasterDetailTrait

**Purpose**: Handle one-to-many relationships (master-detail pattern)

**Type**: Trait (for composition)

### Methods

#### public function storeItems($model, $foreign_key, $master_object, $detail_id, ?Callable $transformer = null)
Save detail records from session into database, linking to master record.

**Parameters:**
- `$model` (string): Detail model class name
- `$foreign_key` (string): Detail foreign key field (e.g., 'invoice_id')
- `$master_object` (ActiveRecord): Master/parent object
- `$detail_id` (string): Session key where details are stored
- `$transformer` (callable, optional): Function to transform objects before saving

**Usage Example:**
```php
use Adianti\Database\AdiantiMasterDetailTrait;

class InvoiceForm extends TPage {
    use AdiantiMasterDetailTrait;
    
    public function onSave() {
        $invoice = new Invoice();
        $invoice->date = date('Y-m-d');
        $invoice->customer_id = 1;
        $invoice->save();
        
        // Save all detail lines from session
        $this->storeItems(
            'InvoiceLine',      // detail model
            'invoice_id',       // foreign key in InvoiceLine
            $invoice,           // master object
            'invoice_lines'     // session key
        );
    }
}
```

**With Transformer:**
```php
$this->storeItems(
    'InvoiceLine',
    'invoice_id',
    $invoice,
    'invoice_lines',
    function($line) {  // transformer
        $line->tax = $line->quantity * $line->price * 0.1;
        return $line;
    }
);
```

#### public function loadItems($model, $foreign_key, $master_object, $detail_id, ?Callable $transformer = null)
Load detail records from database into session for editing.

**Parameters:**
- `$model` (string): Detail model class name
- `$foreign_key` (string): Foreign key field
- `$master_object` (ActiveRecord): Master object
- `$detail_id` (string): Session key to store details
- `$transformer` (callable, optional): Transform objects after loading

**Usage Example:**
```php
public function onEdit($id) {
    $invoice = Invoice::find($id);
    
    // Load all lines into session for editing
    $this->loadItems(
        'InvoiceLine',
        'invoice_id',
        $invoice,
        'invoice_lines'
    );
    
    // Now session has 'invoice_lines' with all related records
}
```

---

## AdiantiStandardControlTrait

**Purpose**: Base database control for forms and lists

**Type**: Trait (for composition)

### Methods

#### protected function setDatabase($database)
Define which database connection to use.

**Parameters:**
- `$database` (string): Database connection name (typically 'default')

**Usage:**
```php
class UserForm extends TPage {
    use AdiantiStandardControlTrait;
    
    public function __construct() {
        parent::__construct();
        $this->setDatabase('default');
        $this->setActiveRecord('User');
    }
}
```

#### protected function setActiveRecord($activeRecord)
Define which model class to use for data operations.

**Parameters:**
- `$activeRecord` (string): Model class name

---

## Filtering & Criteria Pattern

### Using TCriteria for Filtering

```php
use Adianti\Database\TCriteria;
use Adianti\Database\TFilter;

$criteria = new TCriteria();

// Single filter
$criteria->add(new TFilter('status', '=', 'active'));

// Multiple filters (AND logic)
$criteria->add(new TFilter('created_at', '>=', '2024-01-01'));
$criteria->add(new TFilter('deleted_at', 'is null'));

// Order by
$criteria->setOrder('created_at', 'DESC');

// Limit/offset
$criteria->setLimit(10);
$criteria->setOffset(0);

$items = AdiantiDatabaseWidgetTrait::getItemsFromModel(
    'default',
    'User',
    'id',
    'name',
    'name',
    $criteria
);
```

### Filter Operators

Common operators:
- `=`: Equals
- `!=`: Not equals
- `>`: Greater than
- `<`: Less than
- `>=`: Greater or equal
- `<=`: Less or equal
- `like`: Pattern match
- `ilike`: Case-insensitive pattern
- `in`: In list
- `not in`: Not in list
- `is null`: Is null
- `is not null`: Is not null
- `between`: Between values

---

## Related Documentation
- See 01_CORE_FOUNDATION.md for application setup
- See 02_SERVICES.md for REST service integration
- See 04_FORM_TRAITS.md for form handling
- See 05_LIST_TRAITS.md for list display
