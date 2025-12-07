# Adianti Framework API 8.3 - Complete Reference

This documentation is organized for efficient use with Claude Code. Each section covers a specific functional area of the Adianti Framework.

## Documentation Structure

### Core Framework
- **01_CORE_FOUNDATION.md** - Application initialization, loader, and core services
  - AdiantiApplicationConfig
  - AdiantiApplicationLoader
  - AdiantiCoreApplication
  - AdiantiCoreLoader
  - AdiantiCoreTranslator

### Services & Features
- **02_SERVICES.md** - Backend services and API endpoints
  - AdiantiAutocompleteService
  - AdiantiMultiSearchService
  - AdiantiRecordService
  - AdiantiUploaderService
  - AdiantiHttpClient

### Traits for Database Operations
- **03_DATABASE_TRAITS.md** - Database interaction and ORM support
  - AdiantiDatabaseWidgetTrait
  - AdiantiFileSaveTrait
  - AdiantiMasterDetailTrait
  - AdiantiStandardControlTrait

### UI & Form Traits
- **04_FORM_TRAITS.md** - Form handling and data binding
  - AdiantiStandardFormTrait
  - AdiantiStandardFormListTrait
  - AdiantiPageControlTrait

### List & Collection Traits
- **05_LIST_TRAITS.md** - List/collection management and display
  - AdiantiStandardListTrait
  - AdiantiStandardCollectionTrait
  - AdiantiStandardListExportTrait

### Utilities & Helpers
- **06_UTILITIES.md** - Helper functions and utilities
  - AdiantiHelpers
  - AdiantiClassMap
  - AdiantiStringConversion
  - AdiantiTemplateHandler
  - AdiantiTemplateParser
  - AdiantiCoreCache classes

## Quick Navigation

### By Use Case

**Building a CRUD Application**
1. Start with Core Foundation (01_CORE_FOUNDATION.md)
2. Review Form Traits (04_FORM_TRAITS.md)
3. Check List Traits (05_LIST_TRAITS.md)
4. Reference Database Traits (03_DATABASE_TRAITS.md)

**Building an API/Service**
1. Review Services (02_SERVICES.md)
2. Check RecordService for REST patterns
3. Reference AdiantiHttpClient for external requests

**Working with Files**
1. See AdiantiFileSaveTrait in 03_DATABASE_TRAITS.md
2. Check AdiantiUploaderService in 02_SERVICES.md

**Database Queries & Filtering**
1. Reference AdiantiDatabaseWidgetTrait in 03_DATABASE_TRAITS.md
2. Check AdiantiStandardCollectionTrait in 05_LIST_TRAITS.md

**Exporting Data**
1. Review AdiantiStandardListExportTrait in 05_LIST_TRAITS.md
2. Supports CSV, XLS, XML, PDF formats

## Class Categories

### Static Helper Classes
- AdiantiApplicationConfig
- AdiantiApplicationLoader
- AdiantiCoreApplication
- AdiantiCoreLoader
- AdiantiCoreTranslator
- AdiantiClassMap
- AdiantiHelpers
- AdiantiHttpClient

### Service Classes (typically instantiated)
- AdiantiAutocompleteService
- AdiantiMultiSearchService
- AdiantiRecordService
- AdiantiUploaderService
- AdiantiTemplateHandler
- AdiantiTemplateParser

### Traits (for composition/mixins)
- AdiantiDatabaseWidgetTrait
- AdiantiFileSaveTrait
- AdiantiMasterDetailTrait
- AdiantiPageControlTrait
- AdiantiStandardCollectionTrait
- AdiantiStandardControlTrait
- AdiantiStandardFormListTrait
- AdiantiStandardFormTrait
- AdiantiStandardListExportTrait
- AdiantiStandardListTrait

## Common Parameters & Conventions

### Database Parameters
- `$database`: Database connection identifier (string)
- `$model`: Active Record class name (string)
- `$criteria`: TCriteria object for filtering and sorting

### UI Parameters
- `$param`: HTTP GET/POST parameters (array)
- `$formName`: Form identifier for data binding (string)
- `$class`: Controller/page class name (string)
- `$method`: Method to execute in controller (string)

### File Parameters
- `$input_name`: HTML form input field name (string)
- `$target_path`: Filesystem path for file storage (string)
- `$attr_file`: Active Record attribute for file storage (string)

### Callbacks & Transformers
- `$callback`: Callable PHP function for post-processing
- `$transformer`: Callable for object transformation
- `$filterTransformer`: Callable to transform filter values

## Framework Patterns

### Master-Detail Pattern
Used for one-to-many relationships. See AdiantiMasterDetailTrait.
- Master object (parent record)
- Detail collection (child records)
- Session-based temporary storage before final save

### CRUD Pattern
Create, Read, Update, Delete operations standardized across traits.
- Form-based edit/create (AdiantiStandardFormTrait)
- List-based display and inline editing (AdiantiStandardListTrait)
- Service-based REST operations (AdiantiRecordService)

### Export Pattern
Multi-format export from datagrids and lists.
- CSV, XLS, XML, PDF formats (AdiantiStandardListExportTrait)
- Configurable output and formatting

### Filter & Search Pattern
Dynamic filtering and searching with customizable operators.
- Add multiple filter fields (addFilterField)
- Custom filter operators (like, =, >, <, etc.)
- Transformer functions for value preparation

## Tips for Claude Code Usage

1. **Reference Specific Classes**: When analyzing or building code, reference the specific class documentation file by name (e.g., "See 03_DATABASE_TRAITS.md for AdiantiDatabaseWidgetTrait")

2. **Method Signatures**: Each method includes its full signature with parameter types and descriptions

3. **Parameters Format**: Common patterns use `$param = null` for HTTP parameters

4. **Callbacks**: Look for methods accepting `Callable` parameters for custom business logic

5. **Traits vs Classes**: Traits are mixins for inheritance; classes are typically static helpers or services

## Version Information

Framework Version: 8.3
Documentation extracted from official Adianti API Reference

---

*Generated for optimal use with Claude Code - modular structure allows targeted lookups and full context for implementation tasks.*
