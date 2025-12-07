# Adianti Framework API 8.3 - Claude Code Documentation
## Complete, Organized Reference for AI-Assisted Development

---

## What You Have

This is a complete reorganization of the Adianti Framework 8.3 API documentation into modular, searchable files optimized for use with **Claude Code**. The original 137-page PDF has been restructured into focused modules that are easier for AI assistants to analyze and reference.

---

## File Structure

```
00_INDEX.md              - Navigation guide & overview (START HERE)
01_CORE_FOUNDATION.md    - Application setup & core classes
02_SERVICES.md           - REST services, HTTP client, file uploads
03_DATABASE_TRAITS.md    - ORM, queries, file handling
04_FORM_TRAITS.md        - Form building & data handling
05_LIST_TRAITS.md        - Lists, filtering, exporting
06_UTILITIES.md          - Helpers, translation, caching
07_QUICK_REFERENCE.md    - Fast lookup for common patterns
```

---

## Key Improvements Over Original PDF

### ✅ Modular Organization
- **Before**: 137 pages in single PDF document
- **After**: 8 focused markdown files by functional area

### ✅ Searchable Text
- **Before**: Embedded in PDF, keyword searching difficult
- **After**: Plain text markdown, full-text search support

### ✅ Code Examples
- **Before**: Minimal examples
- **After**: Practical usage examples for every feature

### ✅ Cross-References
- **Before**: Hard to navigate between related topics
- **After**: Clear links between documents

### ✅ Hierarchical Structure
- **Before**: Alphabetical class listing
- **After**: Organized by use case and functionality

### ✅ AI-Friendly Format
- **Before**: PDF rendering issues with code formatting
- **After**: Clean markdown with proper syntax highlighting

---

## How to Use with Claude Code

### Method 1: Copy/Paste Content
When working on a specific feature, copy relevant sections from the markdown files into your Claude Code context window.

**Example:**
```
You're building a form with file upload.
Copy content from 04_FORM_TRAITS.md (form handling)
and 03_DATABASE_TRAITS.md (AdiantiFileSaveTrait)
into your conversation.
```

### Method 2: Reference by Document
Point Claude to specific documentation when asking for help.

**Example:**
```
"According to 03_DATABASE_TRAITS.md, I need to use AdiantiFileSaveTrait.
Can you help me implement saveFiles() with..."
```

### Method 3: Search & Find
Each document uses clear headings and code blocks. Use Ctrl+F to search within a document.

**Example Searches:**
- "saveFile" → Find file handling methods
- "TCriteria" → Find query/filtering examples
- "onSave" → Find save handler patterns
- "export" → Find export-to-CSV functionality

### Method 4: Stack Multiple Documents
When building complex features, keep multiple documents open and cross-reference.

**Example:**
1. Open 04_FORM_TRAITS.md for form setup
2. Open 03_DATABASE_TRAITS.md for database operations
3. Open 02_SERVICES.md for REST integration
4. Cross-reference between documents

---

## Common Workflows

### Building a CRUD Application
1. Read 00_INDEX.md "Building a CRUD Application" section
2. Reference 01_CORE_FOUNDATION.md for bootstrap
3. Reference 04_FORM_TRAITS.md for form page
4. Reference 05_LIST_TRAITS.md for list page
5. Reference 03_DATABASE_TRAITS.md for database ops

### Adding File Upload
1. Open 04_FORM_TRAITS.md
2. Scroll to AdiantiStandardFormTrait
3. Jump to 03_DATABASE_TRAITS.md → AdiantiFileSaveTrait
4. Copy code example and adapt

### Exporting to Excel
1. Open 05_LIST_TRAITS.md
2. Find AdiantiStandardListExportTrait
3. Copy onExportXLS example
4. Add to your list class

### Building an API
1. Open 02_SERVICES.md
2. Find AdiantiRecordService
3. See usage examples
4. Reference 03_DATABASE_TRAITS.md for queries

### Master-Detail Forms
1. Open 04_FORM_TRAITS.md
2. Find AdiantiPageControlTrait
3. Jump to 03_DATABASE_TRAITS.md → AdiantiMasterDetailTrait
4. Follow complete example

---

## Document Contents Summary

### 00_INDEX.md
**Purpose:** Navigation and orientation
**Contains:** 
- Documentation structure overview
- Quick navigation by use case
- Class categories and conventions
- Framework patterns overview

**Use When:** Starting out, looking for where something is documented

---

### 01_CORE_FOUNDATION.md
**Purpose:** Application bootstrap and core setup
**Contains:**
- AdiantiApplicationConfig (configuration)
- AdiantiApplicationLoader (autoloading)
- AdiantiCoreApplication (request handling)
- AdiantiCoreLoader (class resolution)
- AdiantiCoreTranslator (translation/i18n)
- Bootstrap pattern examples

**Use When:** Setting up a new application or understanding core flow

---

### 02_SERVICES.md
**Purpose:** Backend services and API integration
**Contains:**
- AdiantiAutocompleteService (autocomplete search)
- AdiantiMultiSearchService (advanced search)
- AdiantiRecordService (REST CRUD operations)
- AdiantiUploaderService (file uploads)
- AdiantiHttpClient (external API calls)
- Service integration patterns

**Use When:** Building APIs, handling uploads, calling external services

---

### 03_DATABASE_TRAITS.md
**Purpose:** Database operations and ORM
**Contains:**
- AdiantiDatabaseWidgetTrait (populate widgets from DB)
- AdiantiFileSaveTrait (file storage and retrieval)
- AdiantiMasterDetailTrait (one-to-many relationships)
- AdiantiStandardControlTrait (base DB control)
- TCriteria/TFilter usage
- Complete filtering examples

**Use When:** Working with database, saving files, querying records

---

### 04_FORM_TRAITS.md
**Purpose:** Form building and data binding
**Contains:**
- AdiantiStandardFormTrait (basic forms)
- AdiantiStandardFormListTrait (form + list combo)
- AdiantiPageControlTrait (page control)
- Complete form implementation examples
- Form + list integration example

**Use When:** Creating forms, handling save/edit operations

---

### 05_LIST_TRAITS.md
**Purpose:** List/datagrid display and operations
**Contains:**
- AdiantiStandardListTrait (lists with filtering)
- AdiantiStandardCollectionTrait (advanced collections)
- AdiantiStandardListExportTrait (export to CSV/XLS/PDF)
- Filtering and search examples
- Master-detail with inline editing
- Complete list implementations

**Use When:** Building list pages, adding filters, exporting data

---

### 06_UTILITIES.md
**Purpose:** Helper functions and utility classes
**Contains:**
- AdiantiHelpers (global helpers)
- AdiantiClassMap (class registry)
- AdiantiStringConversion (string utilities)
- AdiantiTemplateHandler (template processing)
- AdiantiTemplateParser (template parsing)
- Cache classes
- Logging and debugging
- Validation patterns
- Performance optimization tips

**Use When:** Using global helpers, debugging, optimizing performance

---

### 07_QUICK_REFERENCE.md
**Purpose:** Fast lookup and common patterns
**Contains:**
- Architecture overview
- Most-used methods by category
- 6 complete working patterns
- Filter operators reference
- Database operations reference
- Common parameters
- Error handling pattern
- File reference table
- Quick tips for Claude Code

**Use When:** Need a quick answer or pattern reference

---

## Tips for Effective Usage with Claude Code

### 1. Be Specific in Your Requests
❌ "How do I save data?"
✅ "According to 04_FORM_TRAITS.md, how do I implement onSave() to save form data using AdiantiStandardFormTrait?"

### 2. Provide Context
❌ "Add file upload"
✅ "I'm building a form using AdiantiStandardFormTrait (04_FORM_TRAITS). I need to add file upload. Can you show me the implementation using AdiantiFileSaveTrait from 03_DATABASE_TRAITS?"

### 3. Reference Multiple Docs
❌ Just reference one document
✅ "I need to create a list with filtering. Reference 05_LIST_TRAITS.md for AdiantiStandardListTrait, cross with 03_DATABASE_TRAITS.md for TCriteria"

### 4. Copy Relevant Sections
When asking for help, include the relevant documentation section:
```
From 04_FORM_TRAITS.md - AdiantiStandardFormTrait:
[Copy the method signatures and description]

Now help me implement...
```

### 5. Ask for Adaptations
✅ "Using the example from 05_LIST_TRAITS.md, how would I modify it to..."
✅ "The pattern in 03_DATABASE_TRAITS.md shows saveFile(), but I need to save multiple files. Can you adapt it?"

---

## Framework Concepts to Know

### Traits
Reusable behavior mixins. A class using a trait gets all its methods.
```php
class MyForm extends TPage {
    use AdiantiStandardFormTrait;  // Now has all form methods
}
```

### Active Records
Database objects that map to tables. Each row = one object.
```php
$user = User::find(1);      // Get record
$user->name = 'John';       // Modify
$user->save();              // Save back to DB
```

### Criteria
Query builders for flexible database searching.
```php
$criteria = new TCriteria();
$criteria->add(new TFilter('status', '=', 'active'));
$users = User::find($criteria);
```

### Static Methods
Methods called on the class, not an instance.
```php
AdiantiCoreApplication::run();  // Called directly, no 'new'
```

### Callbacks/Transformers
Functions passed to methods for custom processing.
```php
$this->setTransformer(function($object) {
    // Modify object before display
    return $object;
});
```

---

## Version Information
- **Framework Version**: 8.3
- **Original Source**: Official Adianti Framework PDF Documentation (137 pages)
- **Restructured For**: Claude Code and AI-assisted development
- **Format**: Markdown (plain text, searchable)

---

## Notes for Claude Code Users

This documentation is structured to be:
1. **Scannable** - Use Ctrl+F or Cmd+F to search quickly
2. **Copyable** - Paste code examples directly into your project
3. **Referenceable** - Point to specific documents in conversations
4. **Contextual** - Examples show complete working implementations
5. **Hierarchical** - Start with INDEX, drill down to details

When using Claude Code:
- Paste in specific methods you need help with
- Reference document names for clarity: "See 03_DATABASE_TRAITS.md"
- Copy working examples and adapt them
- Use QUICK_REFERENCE.md for common patterns
- Cross-reference related documents

---

## Troubleshooting Documentation

**Can't find something?**
1. Check 00_INDEX.md for navigation
2. Try searching 07_QUICK_REFERENCE.md
3. Use Ctrl+F within documents to search
4. Check "Related Documentation" links at bottom of each section

**Need a complete example?**
1. Each document has "Complete Implementation" or "Integration Example" sections
2. Copy the full example and adapt for your use case
3. Check QUICK_REFERENCE.md for patterns

**Confused about which document?**
1. Open 00_INDEX.md
2. Look at "By Use Case" section
3. Follow the recommended reading order

---

## Support References

For additional help:
- Official Adianti: https://adianti.io
- Framework Documentation: Check included references
- GitHub: Adianti framework repository
- Community: Adianti forums and discussions

---

**Happy coding! This documentation is optimized for Claude Code to help you build Adianti applications efficiently.**

---

Last updated: 2025
Framework version documented: 8.3
