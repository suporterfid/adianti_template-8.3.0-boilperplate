# 04 - FORM TRAITS
## Form Handling & Data Binding

---

## AdiantiStandardFormTrait

**Purpose**: Handle basic form operations (create, edit, save, delete)

**Type**: Trait (for composition)

### Methods

#### public function setAfterSaveAction($action)
Define action to execute after form is saved successfully.

**Parameters:**
- `$action` (string): Action specification (can be page navigation, reload, etc.)

**Usage:**
```php
class UserForm extends TPage {
    use AdiantiStandardFormTrait;
    
    public function __construct() {
        parent::__construct();
        // After save, show confirmation and go to list
        $this->setAfterSaveAction('UserList');
    }
}
```

#### public function setAfterSaveCallback($callback)
Define callback function to execute after form saves.

**Parameters:**
- `$callback` (callable): PHP function to call after save

**Usage:**
```php
$this->setAfterSaveCallback(function($object) {
    // Custom logic after save
    Log::info('User saved: ' . $object->name);
    
    // Can modify object or take other actions
    if ($object->id) {
        // Send notification
        Mail::send('new-user@example.com', $object->name);
    }
});
```

#### public function setUseMessages($bool)
Enable/disable automatic success/error messages after operations.

**Parameters:**
- `$bool` (boolean): True to show messages, false to suppress

**Usage:**
```php
$this->setUseMessages(true);  // Show "Record saved successfully"
$this->setUseMessages(false); // No automatic messages
```

#### public function onSave()
Save form data to database. Override in subclass for custom behavior.

**Usage:**
```php
class UserForm extends TPage {
    use AdiantiStandardFormTrait;
    
    public function onSave() {
        try {
            // Get form data
            $data = $this->form->getData();
            
            // Validate
            if (empty($data->name)) {
                throw new Exception('Name is required');
            }
            
            // Create/update object
            $user = $data->id ? User::find($data->id) : new User();
            $user->fromArray((array)$data);
            $user->save();
            
            // Show message
            new TMessage('info', 'Saved successfully');
            
            // Execute after-save action
            $this->onAfterSave();
            
        } catch (Exception $e) {
            new TMessage('error', $e->getMessage());
        }
    }
}
```

#### public function onClear($param)
Clear all form fields. Called when user clicks "Clear" button.

**Parameters:**
- `$param` (array): HTTP parameters (typically empty)

**Usage:**
```php
public function onClear($param) {
    $this->form->clear();
}
```

#### public function onEdit($param)
Load record for editing. Called when user clicks "Edit" button from list.

**Parameters:**
- `$param` (array): HTTP parameters containing record ID

**Usage:**
```php
public function onEdit($param) {
    // param typically contains: ['id' => 123]
    $id = $param['id'];
    
    $user = User::find($id);
    if ($user) {
        $this->form->setData($user);
    } else {
        new TMessage('error', 'Record not found');
    }
}
```

#### protected function setDatabase($database)
Define database connection to use.

**Parameters:**
- `$database` (string): Connection name

#### protected function setActiveRecord($activeRecord)
Define model class to use.

**Parameters:**
- `$activeRecord` (string): Model class name

---

## AdiantiStandardFormListTrait

**Purpose**: Combined form + list interface for editing and viewing records

**Type**: Trait (for composition)

### Methods

#### public function setAfterSaveAction($action)
Define post-save action (same as AdiantiStandardFormTrait).

#### public function setUseMessages($bool)
Enable/disable messages (same as AdiantiStandardFormTrait).

#### public function setLimit($limit)
Set number of records to display per page in the list.

**Parameters:**
- `$limit` (integer): Records per page

**Usage:**
```php
$this->setLimit(10);  // Show 10 records per page
```

#### public function setDefaultOrder($order, $direction = 'asc')
Set default sorting for the list.

**Parameters:**
- `$order` (string): Field name to sort by
- `$direction` (string): 'asc' or 'desc'

**Usage:**
```php
$this->setDefaultOrder('created_at', 'desc');  // Newest first
```

#### public function setCriteria($criteria)
Set filter criteria for the list.

**Parameters:**
- `$criteria` (TCriteria): Filter criteria object

**Usage:**
```php
use Adianti\Database\TCriteria;
use Adianti\Database\TFilter;

$criteria = new TCriteria();
$criteria->add(new TFilter('status', '=', 'active'));
$this->setCriteria($criteria);
```

#### public function setTransformer($callback)
Transform objects before loading into list.

**Parameters:**
- `$callback` (callable): Function to transform each object

**Usage:**
```php
$this->setTransformer(function($object) {
    // Format dates, hide sensitive data, etc.
    $object->display_name = strtoupper($object->name);
    return $object;
});
```

#### public function onReload($param = NULL)
Reload the list with current filters and pagination.

**Parameters:**
- `$param` (array, optional): HTTP parameters

#### public function onSave()
Save form data (same as AdiantiStandardFormTrait).

#### public function onDelete($param)
Delete a record after user confirmation.

**Parameters:**
- `$param` (array): Record ID and other parameters

#### public function Delete($param)
Actually perform the deletion (called after confirmation).

#### public function onClear($param)
Clear the form.

#### public function onEdit($param)
Load record into form for editing.

#### public function show()
Display the page with form and list.

#### protected function setDatabase($database)
Set database connection.

#### protected function setActiveRecord($activeRecord)
Set model class.

---

## AdiantiPageControlTrait

**Purpose**: Base functionality for page controllers

**Type**: Trait (for composition)

### Methods

#### public function run()
Interpret and execute action based on URL parameters.

Called automatically by the framework. Dispatches requests to appropriate handler methods (onEdit, onSave, etc.).

#### public function setPageName($name)
Set the page identifier/title.

**Parameters:**
- `$name` (string): Page name

#### public function getClassName()
Get the page class name.

**Returns:** (string) Class name

#### public function setIsWrapped($bool)
Define if element is wrapped inside another container.

**Parameters:**
- `$bool` (boolean): True if wrapped

#### public function callIfExists($method, $param)
Call a method only if it exists in the class.

**Parameters:**
- `$method` (string): Method name
- `$param` (mixed): Parameter to pass

**Usage:**
```php
$this->callIfExists('onAfterLoad', $data);
```

---

## Form Trait Integration Example

### Complete Form Implementation

```php
use Adianti\Control\TPage;
use Adianti\Database\AdiantiStandardFormTrait;

class UserForm extends TPage {
    use AdiantiStandardFormTrait;
    
    private $form;
    
    public function __construct() {
        parent::__construct();
        
        // Configure database
        $this->setDatabase('default');
        $this->setActiveRecord('User');
        $this->setUseMessages(true);
        $this->setAfterSaveAction('UserList');
        
        // Build form
        $this->form = new TForm('user_form');
        
        $fieldset = new TFieldset('User Data');
        
        $id = new THidden('id');
        $fieldset->addField($id);
        
        $name = new TEntry('name');
        $name->setLabel('Name');
        $fieldset->addField($name);
        
        $email = new TEntry('email');
        $email->setLabel('Email');
        $fieldset->addField($email);
        
        $this->form->addField($fieldset);
        
        // Add buttons
        $this->form->addField(new TFormSeparator());
        
        $button_save = new TButton('save');
        $button_save->setAction(new TAction([$this, 'onSave']));
        $button_save->setLabel('Save');
        
        $button_clear = new TButton('clear');
        $button_clear->setAction(new TAction([$this, 'onClear']));
        $button_clear->setLabel('Clear');
        
        $this->form->addField($button_save);
        $this->form->addField($button_clear);
        
        // Container
        $container = new TDiv();
        $container->add($this->form);
        
        parent::add($container);
    }
    
    public function onEdit($param) {
        if (isset($param['id'])) {
            $user = User::find($param['id']);
            if ($user) {
                $this->form->setData($user);
            }
        }
    }
    
    public function onSave() {
        try {
            $data = $this->form->getData();
            
            $user = $data->id ? User::find($data->id) : new User();
            $user->name = $data->name;
            $user->email = $data->email;
            $user->save();
            
            new TMessage('info', 'User saved successfully');
            
            // Redirect to list
            AdiantiCoreApplication::gotoPage('UserList');
            
        } catch (Exception $e) {
            new TMessage('error', $e->getMessage());
        }
    }
    
    public function onClear($param) {
        $this->form->clear();
    }
}
```

### Form + List Integration

```php
class UserFormList extends TPage {
    use AdiantiStandardFormListTrait;
    
    private $form;
    private $list;
    
    public function __construct() {
        parent::__construct();
        
        // Configuration
        $this->setDatabase('default');
        $this->setActiveRecord('User');
        $this->setLimit(10);
        $this->setDefaultOrder('id', 'desc');
        $this->setUseMessages(true);
        
        // Build form for filtering
        $this->form = new TForm('filter_form');
        
        $fieldset = new TFieldset('Filters');
        $search = new TEntry('search');
        $search->setLabel('Search by name');
        $fieldset->addField($search);
        $this->form->addField($fieldset);
        
        // Button to search
        $btn_search = new TButton('search');
        $btn_search->setLabel('Search');
        $btn_search->setAction(new TAction([$this, 'onSearch']));
        $this->form->addField($btn_search);
        
        // Build list
        $this->list = new TDataGrid();
        $this->list->addColumn(new TDataGridColumn('id', 'ID', '10%'));
        $this->list->addColumn(new TDataGridColumn('name', 'Name', '50%'));
        $this->list->addColumn(new TDataGridColumn('email', 'Email', '40%'));
        
        $action_edit = new TDataGridAction([$this, 'onEdit']);
        $action_edit->setLabel('Edit');
        $this->list->addAction($action_edit);
        
        // Container
        $container = new TDiv();
        $container->add($this->form);
        $container->add($this->list);
        
        parent::add($container);
    }
    
    public function onSearch($param) {
        // Filter implementation
        $criteria = new TCriteria();
        if (!empty($param['search'])) {
            $criteria->add(new TFilter('name', 'like', '%' . $param['search'] . '%'));
        }
        $this->setCriteria($criteria);
        $this->onReload();
    }
}
```

---

## Related Documentation
- See 03_DATABASE_TRAITS.md for database operations
- See 05_LIST_TRAITS.md for advanced list features
- See 02_SERVICES.md for REST integration
