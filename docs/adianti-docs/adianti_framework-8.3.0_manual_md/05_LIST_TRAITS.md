# 05 - LIST TRAITS
## List & Collection Management

---

## AdiantiStandardListTrait

**Purpose**: Display, filter, edit, and delete records in a datagrid

**Type**: Trait (for composition)

### Methods

#### public function enableTotalRow()
Enable a row at the bottom of the datagrid showing totals for numeric columns.

**Usage:**
```php
class SalesOrderList extends TPage {
    use AdiantiStandardListTrait;
    
    public function __construct() {
        parent::__construct();
        $this->enableTotalRow();  // Show totals row
    }
}
```

#### public function onInlineEdit($param)
Handle inline editing of a single cell in the datagrid.

**Parameters:**
- `$param` (array): Contains:
  - `key`: Object ID
  - Field name: Object attribute to update
  - Value: New attribute value

**Usage:**
```php
public function onInlineEdit($param) {
    // param['key'] = record id
    // param['status'] = new value for status field
    // Update object and save
}
```

#### public function onDelete($param)
Ask user for confirmation before deleting a record.

**Parameters:**
- `$param` (array): Record ID and parameters

#### public function Delete($param)
Actually delete the record (called after confirmation).

**Parameters:**
- `$param` (array): Record ID

#### public function onDeleteCollection($param)
Ask for confirmation before deleting multiple records.

**Parameters:**
- `$param` (array): Record IDs and parameters

#### public function deleteCollection($param)
Delete multiple records at once.

**Parameters:**
- `$param` (array): Record IDs to delete

**Usage:**
```php
public function deleteCollection($param) {
    // Delete multiple selected records
    // Typically called from checkbox selections in grid
}
```

#### protected function setLimit($limit)
Set number of records per page.

**Parameters:**
- `$limit` (integer): Records to show per page

**Usage:**
```php
$this->setLimit(25);  // Show 25 records per page
```

#### protected function setCollectionObject($object)
Set the datagrid/collection widget to display records.

**Parameters:**
- `$object` (TWidget): Datagrid or list widget

#### protected function enableTransactionDebug()
Enable transaction debugging to see SQL queries executed.

**Usage:**
```php
$this->enableTransactionDebug();  // Shows SQL in log
```

#### protected function setOrderCommand($order_column, $order_command)
Set custom SQL ORDER BY clause for specific column.

**Parameters:**
- `$order_column` (string): Column to order by
- `$order_command` (string): Custom SQL ORDER command

#### protected function setDefaultOrder($order, $direction = 'asc')
Set default sorting when page loads.

**Parameters:**
- `$order` (string): Field name
- `$direction` (string): 'asc' or 'desc'

**Usage:**
```php
$this->setDefaultOrder('created_at', 'desc');  // Newest first
```

#### protected function setFilterField($filterField)
Define field for filtering (backward compatibility).

**Parameters:**
- `$filterField` (string): Field name to filter

**Note:** Use addFilterField() instead for multiple filters.

#### protected function setOperator($operator)
Set filter operator (backward compatibility).

**Parameters:**
- `$operator` (string): Operator like 'like', '=', '>'

#### protected function addFilterField($filterField, $operator = 'like', $formFilter = NULL, $filterTransformer = NULL, $logic_operator = TExpression::AND_OPERATOR)
Add a field that can be filtered.

**Parameters:**
- `$filterField` (string): Database field name
- `$operator` (string): Comparison operator ('like', '=', '>', '<', etc.)
- `$formFilter` (string, optional): Form field name if different from database field
- `$filterTransformer` (callable, optional): Transform filter value before applying
- `$logic_operator` (string): AND_OPERATOR or OR_OPERATOR for combining filters

**Usage:**
```php
$this->addFilterField('name', 'like', 'search_name');
$this->addFilterField('status', '=', 'filter_status');
$this->addFilterField('created_at', '>=', 'date_from', function($value) {
    return date('Y-m-d', strtotime($value));
});
```

#### protected function setCriteria($criteria)
Set filter criteria programmatically.

**Parameters:**
- `$criteria` (TCriteria): Filter criteria object

#### protected function setTransformer($callback)
Transform objects before loading into datagrid.

**Parameters:**
- `$callback` (callable): Function to transform each object

#### protected function setAfterLoadCallback($callback)
Execute callback after records are loaded (before display).

**Parameters:**
- `$callback` (callable): Function to call after load

#### protected function setAfterSearchCallback($callback)
Execute callback after search/filter is applied.

**Parameters:**
- `$callback` (callable): Function after search

#### public function onSearch($param = null)
Register filter in session and reload list.

**Parameters:**
- `$param` (array, optional): Filter parameters from form

#### protected function clearFilters()
Clear all active filters.

**Usage:**
```php
public function onClearFilters() {
    $this->clearFilters();
    $this->onReload();
}
```

#### public function onReload($param = NULL)
Load datagrid with database objects.

**Parameters:**
- `$param` (array, optional): Parameters

#### public function show()
Display the page with the datagrid.

#### protected function setDatabase($database)
Set database connection.

**Parameters:**
- `$database` (string): Connection name

#### protected function setActiveRecord($activeRecord)
Set model class to use.

**Parameters:**
- `$activeRecord` (string): Model class name

---

## AdiantiStandardCollectionTrait

**Purpose**: Advanced collection/list handling with advanced filtering

**Type**: Trait (for composition)

### Methods

#### protected function setLimit($limit)
Set records per page (same as AdiantiStandardListTrait).

#### protected function setCollectionObject($object)
Set the datagrid widget.

#### protected function enableTransactionDebug()
Enable transaction debugging.

#### protected function setOrderCommand($order_column, $order_command)
Set custom ORDER BY.

#### protected function setDefaultOrder($order, $direction = 'asc')
Set default sorting.

#### protected function setFilterField($filterField)
Set filterable field.

#### protected function setOperator($operator)
Set filter operator.

#### protected function addFilterField($filterField, $operator = 'like', $formFilter = NULL, $filterTransformer = NULL, $logic_operator = TExpression::AND_OPERATOR)
Add filterable field with advanced options.

#### protected function setCriteria($criteria)
Set criteria programmatically.

#### protected function setTransformer($callback)
Transform objects before display.

#### protected function setAfterLoadCallback($callback)
Callback after loading.

#### protected function setAfterSearchCallback($callback)
Callback after search.

#### public function onSearch($param = null)
Handle search/filter.

#### protected function clearFilters()
Clear all filters.

#### public function onReload($param = NULL)
Reload the collection.

#### public function show()
Display the page.

#### protected function setDatabase($database)
Set database.

#### protected function setActiveRecord($activeRecord)
Set model.

---

## AdiantiStandardListExportTrait

**Purpose**: Export datagrid to multiple formats

**Type**: Trait (for composition)

### Methods

#### public function onExportCSV($param)
Export datagrid to CSV format.

**Parameters:**
- `$param` (array): Export parameters

**Usage:**
```php
// Add button to form/page
$btn_export = new TButton('export_csv');
$btn_export->setLabel('Export CSV');
$btn_export->setAction(new TAction([$this, 'onExportCSV']));
```

#### public function onExportXLS($param)
Export datagrid to Excel format (.xls).

**Parameters:**
- `$param` (array): Export parameters

#### public function onExportXML($param)
Export datagrid to XML format.

**Parameters:**
- `$param` (array): Export parameters

#### public function onExportPDF($param)
Export datagrid to PDF format.

**Parameters:**
- `$param` (array): Export parameters

#### protected function exportToCSV($output)
Internal method to export to CSV.

**Parameters:**
- `$output` (string): Output file path

**Returns:** (string) File content

#### protected function exportToXLS($output)
Internal method to export to Excel.

**Parameters:**
- `$output` (string): Output file path

#### protected function exportToXML($output)
Internal method to export to XML.

**Parameters:**
- `$output` (string): Output file path

#### protected function exportToPDF($output)
Internal method to export to PDF.

**Parameters:**
- `$output` (string): Output file path

---

## Complete List Implementation

### Basic List with Filtering & Export

```php
use Adianti\Control\TPage;
use Adianti\Database\AdiantiStandardListTrait;
use Adianti\Database\TCriteria;
use Adianti\Database\TFilter;
use Adianti\Widget\Form\TForm;
use Adianti\Widget\Datagrid\TDataGrid;
use Adianti\Widget\Datagrid\TDataGridColumn;
use Adianti\Widget\Datagrid\TDataGridAction;

class UserList extends TPage {
    use AdiantiStandardListTrait;
    
    private $form;
    private $datagrid;
    
    public function __construct() {
        parent::__construct();
        
        // Configure
        $this->setDatabase('default');
        $this->setActiveRecord('User');
        $this->setLimit(20);
        $this->setDefaultOrder('id', 'desc');
        $this->setUseMessages(true);
        
        // Filter form
        $this->form = new TForm('user_filter');
        $fieldset = new TFieldset('Search Users');
        
        $search = new TEntry('name');
        $search->setLabel('Name');
        $fieldset->addField($search);
        
        $status = new TCombo('status');
        $status->setLabel('Status');
        $status->addItems(['active' => 'Active', 'inactive' => 'Inactive']);
        $fieldset->addField($status);
        
        $this->form->addField($fieldset);
        
        // Search button
        $btn = new TButton('search');
        $btn->setLabel('Search');
        $btn->setAction(new TAction([$this, 'onSearch']));
        $this->form->addField($btn);
        
        // Add filters to handle form fields
        $this->addFilterField('name', 'like', 'name', function($value) {
            return '%' . $value . '%';
        });
        $this->addFilterField('status', '=', 'status');
        
        // Datagrid
        $this->datagrid = new TDataGrid();
        
        $this->datagrid->addColumn(new TDataGridColumn('id', 'ID', '8%'));
        $this->datagrid->addColumn(new TDataGridColumn('name', 'Name', '40%'));
        $this->datagrid->addColumn(new TDataGridColumn('email', 'Email', '32%'));
        $this->datagrid->addColumn(new TDataGridColumn('status', 'Status', '20%'));
        
        // Actions
        $action_edit = new TDataGridAction([$this, 'onEdit']);
        $action_edit->setLabel('Edit');
        $action_edit->setIcon('fa:pencil-square-o');
        $this->datagrid->addAction($action_edit);
        
        $action_delete = new TDataGridAction([$this, 'onDelete']);
        $action_delete->setLabel('Delete');
        $action_delete->setIcon('fa:trash');
        $this->datagrid->addAction($action_delete);
        
        $this->setCollectionObject($this->datagrid);
        
        // Export buttons
        $btn_csv = new TButton('export_csv');
        $btn_csv->setLabel('Export CSV');
        $btn_csv->setAction(new TAction([$this, 'onExportCSV']));
        
        $btn_xls = new TButton('export_xls');
        $btn_xls->setLabel('Export Excel');
        $btn_xls->setAction(new TAction([$this, 'onExportXLS']));
        
        // Add to page
        $container = new TDiv();
        $container->add($this->form);
        $container->add($this->datagrid);
        
        $export_div = new TDiv('margin: 10px 0');
        $export_div->add($btn_csv);
        $export_div->add(' ');
        $export_div->add($btn_xls);
        $container->add($export_div);
        
        parent::add($container);
    }
    
    public function onSearch($param) {
        $criteria = new TCriteria();
        
        if (!empty($param['name'])) {
            $criteria->add(new TFilter('name', 'like', '%' . $param['name'] . '%'));
        }
        
        if (!empty($param['status'])) {
            $criteria->add(new TFilter('status', '=', $param['status']));
        }
        
        $this->setCriteria($criteria);
        $this->onReload();
    }
    
    public function onEdit($param) {
        if (isset($param['id'])) {
            AdiantiCoreApplication::gotoPage('UserForm', 'onEdit', ['id' => $param['id']]);
        }
    }
    
    public function onDelete($param) {
        if (isset($param['id'])) {
            // Confirm deletion
            $question = new TQuestion('Confirm deletion?');
            $question->show();
        }
    }
}
```

### Master-Detail with Inline Editing

```php
class OrderList extends TPage {
    use AdiantiStandardListTrait;
    
    private $datagrid;
    
    public function __construct() {
        parent::__construct();
        
        $this->setDatabase('default');
        $this->setActiveRecord('Order');
        $this->setLimit(10);
        
        $this->datagrid = new TDataGrid();
        
        $col_id = new TDataGridColumn('id', 'ID', '10%');
        $col_customer = new TDataGridColumn('customer_name', 'Customer', '30%');
        $col_total = new TDataGridColumn('total', 'Total', '15%');
        
        // Inline editable column
        $col_status = new TDataGridColumn('status', 'Status', '15%');
        $col_status->setEditable(true);
        
        $this->datagrid->addColumn($col_id);
        $this->datagrid->addColumn($col_customer);
        $this->datagrid->addColumn($col_total);
        $this->datagrid->addColumn($col_status);
        
        $this->enableTotalRow();  // Show total row
        
        $this->setCollectionObject($this->datagrid);
        
        parent::add($this->datagrid);
    }
    
    public function onInlineEdit($param) {
        try {
            $order = Order::find($param['key']);
            if ($order) {
                foreach ($param as $field => $value) {
                    if ($field !== 'key') {
                        $order->$field = $value;
                    }
                }
                $order->save();
                new TMessage('info', 'Updated successfully');
            }
        } catch (Exception $e) {
            new TMessage('error', $e->getMessage());
        }
    }
}
```

---

## Filter & Search Examples

### Date Range Filtering

```php
$this->addFilterField(
    'created_at',
    'between',
    'date_from',
    function($value) {
        return strtotime($value);
    }
);
```

### Numeric Filtering

```php
$this->addFilterField('price', '>=', 'min_price');
$this->addFilterField('price', '<=', 'max_price');
```

### Combined Filters with OR Logic

```php
$this->addFilterField('name', 'like', 'search', null, TExpression::OR_OPERATOR);
$this->addFilterField('email', 'like', 'search', null, TExpression::OR_OPERATOR);
```

---

## Related Documentation
- See 03_DATABASE_TRAITS.md for database operations
- See 04_FORM_TRAITS.md for form integration
- See 01_CORE_FOUNDATION.md for core setup
