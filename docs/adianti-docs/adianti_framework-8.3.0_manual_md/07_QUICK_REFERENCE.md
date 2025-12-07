# QUICK REFERENCE
## Adianti Framework 8.3 - Fast Lookup Guide

---

## Architecture Overview

```
Adianti Framework Structure
├── Core Application Layer (AdiantiCoreApplication)
├── Database Layer (Active Record + ORM)
├── Traits (Reusable Behaviors)
│   ├── Form Traits
│   ├── List Traits
│   ├── Database Traits
│   └── File Handling Traits
├── Services (REST, Upload, Search)
├── Utilities (Helpers, Translation, Cache)
└── UI Widgets (Forms, Datagrids, etc.)
```

---

## Key Class Categories

### Static Helpers (call directly)
- `AdiantiApplicationConfig::start()`
- `AdiantiCoreApplication::run()`
- `AdiantiCoreTranslator::translate()`
- `AdiantiHttpClient::request()`
- `AdiantiHelpers::register()`

### Services (instantiate)
- `new AdiantiRecordService()`
- `new AdiantiUploaderService()`
- `new AdiantiAutocompleteService()`
- `new AdiantiTemplateHandler()`

### Traits (use in classes)
- `use AdiantiStandardFormTrait;`
- `use AdiantiStandardListTrait;`
- `use AdiantiFileSaveTrait;`
- `use AdiantiMasterDetailTrait;`

---

## Most Used Methods

### Application Control
```php
AdiantiCoreApplication::run();              // Start app
AdiantiCoreApplication::executeMethod();    // Run method
AdiantiCoreApplication::gotoPage();         // Navigate
AdiantiCoreApplication::loadPage();         // AJAX load
```

### Forms
```php
$this->form->getData();                     // Get form data
$this->form->setData($object);              // Set form data
$this->form->clear();                       // Clear form
```

### Lists
```php
$this->setDefaultOrder('field', 'desc');    // Default sort
$this->addFilterField('field', 'like');     // Add filter
$this->setLimit(20);                        // Records per page
```

### Database
```php
$object = Model::find($id);                 // Fetch record
$object->save();                            // Save record
$object->delete();                          // Delete record
Model::find([], $criteria);                 // Query with criteria
```

### Files
```php
$this->saveFile($object, $data, 'input', 'path/');
$this->saveFiles($object, $data, 'input', 'path/', Model);
```

### Services
```php
$service = new AdiantiRecordService();
$result = $service->load(['id' => 1]);
$result = $service->store($data);
$result = $service->delete(['id' => 1]);
```

---

## Common Patterns

### 1. Form with Save
```php
class MyForm extends TPage {
    use AdiantiStandardFormTrait;
    
    public function __construct() {
        $this->setDatabase('default');
        $this->setActiveRecord('MyModel');
        $this->setUseMessages(true);
        // Build form...
    }
    
    public function onSave() {
        $data = $this->form->getData();
        // Validate and save
    }
}
```

### 2. List with Filters
```php
class MyList extends TPage {
    use AdiantiStandardListTrait;
    
    public function __construct() {
        $this->setDatabase('default');
        $this->setActiveRecord('MyModel');
        $this->setLimit(20);
        $this->addFilterField('name', 'like');
        // Build datagrid...
    }
    
    public function onSearch($param) {
        $criteria = new TCriteria();
        if (!empty($param['name'])) {
            $criteria->add(new TFilter('name', 'like', '%' . $param['name'] . '%'));
        }
        $this->setCriteria($criteria);
        $this->onReload();
    }
}
```

### 3. Master-Detail
```php
$this->loadItems('ChildModel', 'parent_id', $parent, 'child_key');
// Edit child items in session
$this->storeItems('ChildModel', 'parent_id', $parent, 'child_key');
```

### 4. File Upload
```php
public function onSave() {
    $data = $this->form->getData();
    $object = new MyModel();
    
    $filepath = $this->saveFile(
        $object,
        $data,
        'document',           // input field
        'app/documents/'      // storage path
    );
    
    $object->document_path = $filepath;
    $object->save();
}
```

### 5. REST Service
```php
class MyService extends TPage {
    public function handle($param) {
        $service = new AdiantiRecordService();
        return $service->handle($param);
    }
}
```

### 6. External API Call
```php
$response = AdiantiHttpClient::request(
    'https://api.example.com/users',
    'POST',
    ['name' => 'John', 'email' => 'john@example.com'],
    'Bearer ' . $token
);
```

---

## Filter Operators Quick Reference

```php
// Comparison
'='       => Equals
'!='      => Not equals
'>'       => Greater than
'<'       => Less than
'>='      => Greater or equal
'<='      => Less or equal

// String matching
'like'    => Pattern match (SQL LIKE)
'ilike'   => Case-insensitive pattern

// List operations
'in'      => In list ['a', 'b', 'c']
'not in'  => Not in list

// Null checks
'is null'
'is not null'

// Range
'between' => Between two values
```

---

## Database Operations Quick Reference

### Find Single Record
```php
$user = User::find(1);                      // By ID
$user = User::find(['email' => 'a@b.com']); // By field
```

### Find Multiple Records
```php
$users = User::find();                      // All records
$users = User::find($criteria);             // With criteria

$criteria = new TCriteria();
$criteria->add(new TFilter('status', '=', 'active'));
$criteria->setLimit(10);
$criteria->setOrder('name', 'ASC');
$users = User::find($criteria);
```

### Save/Update
```php
$user = new User();
$user->name = 'John';
$user->email = 'john@example.com';
$user->save();
```

### Delete
```php
$user = User::find(1);
$user->delete();
```

---

## Form Field Types

```php
new TEntry('field');                        // Text input
new TPassword('field');                     // Password
new TTextArea('field');                     // Textarea
new TCombo('field');                        // Dropdown
new TSelect('field');                       // Multi-select
new TCheckGroup('field');                   // Checkboxes
new TRadioGroup('field');                   // Radio buttons
new TFile('field');                         // File upload
new TDate('field');                         // Date picker
new TDateTime('field');                     // Date+time
new TCurrencyEntry('field');                // Currency
```

---

## Datagrid Columns

```php
new TDataGridColumn('field', 'Label', '20%');   // Basic column
$col->setEditable(true);                        // Inline edit
$col->setNumeric(true);                         // Number formatting
$col->setAlign('right');                        // Alignment
```

---

## Common Parameter Arrays

### HTTP Request Parameters
```php
$param = [
    'class'    => 'Controller\\MyClass',
    'method'   => 'onAction',
    'id'       => 123,
    'field'    => 'value'
]
```

### Form Data Object
```php
$data->id         // Record ID
$data->name       // Text field
$data->email      // Email field
$data->created_at // Date field
```

### TCriteria for Queries
```php
$criteria->add(new TFilter('field', 'operator', $value));
$criteria->setLimit($limit);
$criteria->setOffset($offset);
$criteria->setOrder($field, 'ASC'|'DESC');
```

---

## Error Handling Pattern

```php
try {
    // Your code
    $user = User::find($id);
    if (!$user) throw new Exception('User not found');
    
    $user->update($data);
    $user->save();
    
    new TMessage('info', 'Success message');
    
} catch (Exception $e) {
    Log::error($e->getMessage());
    new TMessage('error', 'Error: ' . $e->getMessage());
}
```

---

## Important Methods by Use Case

### Need to display a form
- `setDatabase()` / `setActiveRecord()`
- `form->getData()` / `form->setData()`
- `onSave()` / `onEdit()` / `onClear()`

### Need to display a list
- `setDatabase()` / `setActiveRecord()`
- `setLimit()` / `setDefaultOrder()`
- `addFilterField()` / `setCriteria()`
- `onReload()` / `onSearch()`

### Need to work with files
- `saveFile()` / `saveFiles()`
- `saveBinaryFile()` / `loadBinaryFile()`
- Check upload in `$_FILES`

### Need to handle relationships
- `loadItems()` / `storeItems()` for master-detail
- Foreign keys in database
- Transformer callbacks for data processing

### Need to call external API
- `AdiantiHttpClient::request()`
- Method: GET, POST, PUT, DELETE
- Authentication: Authorization header

### Need to export data
- `onExportCSV()` / `onExportXLS()` / `onExportPDF()`
- Use in list/collection traits

---

## Debugging Helpers

```php
a_dump($variable, 'Title');                 // var_dump with styling

Log::info('Message');                       // Info log
Log::error('Message');                      // Error log
Log::warning('Message');                    // Warning log

enableTransactionDebug();                   // Show SQL queries

AdiantiCoreApplication::getDebugMode();     // Check debug status
AdiantiCoreApplication::getRequestId();     // Unique request ID
```

---

## File Documentation Index

| Document | Content | Best For |
|----------|---------|----------|
| 00_INDEX | Navigation & overview | Finding what you need |
| 01_CORE | App setup, initialization | Bootstrap, core flow |
| 02_SERVICES | REST, HTTP, uploads | APIs, external integration |
| 03_DATABASE | ORM, queries, files | Data operations |
| 04_FORM | Forms, saving data | Create/edit pages |
| 05_LIST | Datagrid, filters, export | List/search pages |
| 06_UTILITIES | Helpers, translation, cache | Utility functions |

---

## Typical Application Flow

```
1. Bootstrap (01_CORE_FOUNDATION)
   AdiantiApplicationConfig::start()
   AdiantiApplicationConfig::load($config)
   AdiantiApplicationConfig::apply()
   AdiantiCoreApplication::run()

2. User Request
   Router maps URL to Controller class

3. Form/List Display (04_FORM_TRAITS or 05_LIST_TRAITS)
   Page class constructed
   Database & model set
   Traits provide behavior
   Page rendered to user

4. User Action (Form Save, List Filter, etc.)
   Handler method called (onSave, onSearch, etc.)
   Database operations (03_DATABASE_TRAITS)
   Response returned to user

5. Data Export/API (02_SERVICES)
   Service classes handle REST operations
   External APIs called (AdiantiHttpClient)
   Files processed (AdiantiFileSaveTrait)
```

---

## Quick Tips for Claude Code

1. **Reference by Document**: Use document names (e.g., "See 03_DATABASE_TRAITS.md") for clarity

2. **Check Trait Requirements**: Always set database and active record before using trait methods

3. **Use Criteria for Complex Queries**: Build TCriteria objects instead of raw SQL where possible

4. **Error Handling**: Wrap database/API calls in try-catch blocks

5. **Validation**: Validate data before saving to database

6. **File Uploads**: Always validate file type and size before storing

7. **Security**: Never trust user input - sanitize and validate everything

8. **Performance**: Use limits and proper indexing for database queries

9. **Logging**: Use Log class for debugging and audit trails

10. **Transactions**: Use database transactions for related operations that must succeed/fail together

---

*Last Updated: Framework 8.3*
*Generated for Claude Code - Use this index to reference complete documentation modules*
