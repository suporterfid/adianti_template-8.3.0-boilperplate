# 01 - CORE FOUNDATION
## Adianti Framework Core Classes & Initialization

---

## AdiantiApplicationConfig

**Purpose**: Application-wide configuration management and setup

**Type**: Static Helper Class

### Methods

#### public static function start()
Start and apply all configuration during application bootstrap.

#### public static function validateExtensions()
Validate that required PHP extensions are loaded. Throws exception if dependencies are missing.

#### public static function load($config)
Load configuration from an associative array.

**Parameters:**
- `$config` (array): Configuration key-value pairs

#### public static function apply()
Apply configurations that change environment variables. Must be called after load().

#### public static function get()
Export current configuration as an array.

**Returns:** (array) Current configuration settings

### Usage Examples

```php
// Bootstrap sequence
AdiantiApplicationConfig::start();
AdiantiApplicationConfig::load($customConfig);
AdiantiApplicationConfig::apply();
```

---

## AdiantiApplicationLoader

**Purpose**: Application class autoloader and class registry

**Type**: Static Helper Class

### Methods

#### public static function getLoadedClasses()
Retrieve list of all classes that have been loaded by this loader.

**Returns:** (array) Loaded class names

#### public static function isLoadedClass($class)
Check if a specific class has already been loaded.

**Parameters:**
- `$class` (string): Class name to check

**Returns:** (boolean) True if class was loaded

#### public static function autoload($class)
Application-level autoloader. Called when a class is referenced but not yet loaded.

**Parameters:**
- `$class` (string): Class name to load

---

## AdiantiCoreApplication

**Purpose**: Core application runtime and request dispatcher

**Type**: Static Helper Class

### Methods

#### public static function run($debug = FALSE)
Execute class/method based on incoming request parameters.

**Parameters:**
- `$debug` (boolean): Activate exception debugging. Shows full stack traces.

**Usage**: Typically called in application bootstrap
```php
AdiantiCoreApplication::run(true); // production: false
```

#### public static function execute($class, $method, $request, $endpoint = null)
Execute an internal method with request data.

**Parameters:**
- `$class` (string): Class name
- `$method` (string): Method name
- `$request` (array): Request parameters (typically $_REQUEST)
- `$endpoint` (string, optional): API endpoint identifier

#### public static function filterInput()
Filter specific framework commands from input to prevent security issues.

#### public static function setRouter(Callable $callback)
Define custom routing callback for URL-to-class mapping.

**Parameters:**
- `$callback` (callable): Function that maps URLs to classes/methods

#### public static function getRouter()
Retrieve the currently registered router callback.

**Returns:** (Callable) Router callback function

#### public static function setActionVerification(Callable $callback)
Set callback to verify if an action is allowed before execution.

**Parameters:**
- `$callback` (callable): Authorization verification function

#### public static function getActionVerification()
Get the current action verification callback.

#### public static function executeMethod($class, $method = NULL, $parameters = NULL)
Execute a specific method of a class with parameters.

**Parameters:**
- `$class` (string): Class name
- `$method` (string, optional): Method name
- `$parameters` (array, optional): Array of parameters to pass to method

**Usage:**
```php
AdiantiCoreApplication::executeMethod('MyApp\\Controller\\Home', 'onLoad', ['id' => 123]);
```

#### public static function processRequest($template)
Process HTTP request and insert result into HTML template.

**Parameters:**
- `$template` (string): HTML template file path or content

**Returns:** (string) Processed HTML

#### public static function gotoPage($class, $method = NULL, $parameters = NULL, $callback = NULL)
Navigate to a different page. Executes JavaScript redirect on client side.

**Parameters:**
- `$class` (string): Destination class
- `$method` (string, optional): Method to execute
- `$parameters` (array, optional): Query parameters
- `$callback` (callable, optional): Post-execution callback

#### public static function loadPage($class, $method = NULL, $parameters = NULL, $timeout = 1)
Asynchronously load a page via AJAX. Returns partial content.

**Parameters:**
- `$class` (string): Class name
- `$method` (string, optional): Method name
- `$parameters` (array, optional): Parameters
- `$timeout` (integer, optional): Request timeout in seconds

#### public static function postExec($class, $method = NULL, $parameters = NULL, $timeout = 1)
Execute method via HTTP POST and return result.

**Parameters:**
- `$class` (string): Class name
- `$method` (string, optional): Method name
- `$parameters` (array, optional): Parameters to POST
- `$timeout` (integer, optional): Request timeout

#### public static function loadPageSimple($class, $method = NULL, $parameters = NULL)
Simplified page loading. Returns only the method result without wrapper.

**Parameters:**
- `$class` (string): Class name
- `$method` (string, optional): Method name
- `$parameters` (array, optional): Parameters

#### public static function loadPageURL($query)
Load page using complete URL query string.

**Parameters:**
- `$query` (string): URL query string (e.g., "class=Home&method=onLoad&id=123")

#### public static function postData($formName, $class, $method = NULL, $parameters = NULL)
Submit form data via POST to specified method.

**Parameters:**
- `$formName` (string): HTML form name/id
- `$class` (string): Destination class
- `$method` (string, optional): Method name
- `$parameters` (array, optional): Additional parameters

#### public static function buildHttpQuery($class, $method = NULL, $parameters = NULL)
Build HTTP query string from class, method, and parameters.

**Parameters:**
- `$class` (string): Class name
- `$method` (string, optional): Method name
- `$parameters` (array, optional): Query parameters

**Returns:** (string) HTTP query string

**Example:**
```php
$url = AdiantiCoreApplication::buildHttpQuery('MyApp\\Page\\User', 'onShow', ['id' => 5]);
// Returns: class=MyApp%5CPage%5CUser&method=onShow&id=5
```

#### public static function reload()
Reload the current page.

#### public static function registerPage($page)
Register a page URL for accessibility control.

**Parameters:**
- `$page` (string): Page path to register

#### public static function errorHandler($errno, $errstr, $errfile, $errline)
Handle catchable PHP errors. Used with set_error_handler().

**Parameters:**
- `$errno` (integer): Error type
- `$errstr` (string): Error message
- `$errfile` (string): File where error occurred
- `$errline` (integer): Line number

#### public static function getHeaders()
Get all HTTP request headers.

**Returns:** (array) Request headers

#### public static function getRequestId()
Get unique execution ID for this request. Useful for logging and tracing.

**Returns:** (string) Request execution ID

#### public static function getDebugMode()
Check if debug mode is currently enabled.

**Returns:** (boolean) Debug status

---

## AdiantiCoreLoader

**Purpose**: Framework class autoloader and class path registry

**Type**: Static Helper Class

### Methods

#### public static function loadClassMap()
Load the class map that defines all framework classes. Called during bootstrap.

#### public static function setClassPath($class, $path)
Register a custom path for a specific class.

**Parameters:**
- `$class` (string): Class name
- `$path` (string): File path to class

#### public static function autoload($className)
Core autoloader called when class is referenced. Resolves class files automatically.

**Parameters:**
- `$className` (string): Class name to load

#### public static function legacyAutoload($class)
Backward compatibility autoloader for older Adianti versions.

**Parameters:**
- `$class` (string): Class name

#### public static function globalScope($class)
Make a class accessible in global scope. Useful for frequently used classes.

**Parameters:**
- `$class` (string): Class name

---

## AdiantiCoreTranslator

**Purpose**: Handle multi-language translation for framework messages

**Type**: Singleton Static Class

### Methods

#### public static function getInstance()
Get singleton translator instance.

**Returns:** (AdiantiCoreTranslator) Translator instance

#### public static function setLanguage($lang)
Set the target language for translation.

**Parameters:**
- `$lang` (string): Language code (e.g., 'en', 'pt', 'es')

#### public static function getLanguage()
Get currently active language.

**Returns:** (string) Language code

#### public static function translate($word, $param1 = NULL, $param2 = NULL, $param3 = NULL, $param4 = NULL)
Translate a word/message to the active language. Supports parameter substitution.

**Parameters:**
- `$word` (string): Word/message key to translate
- `$param1` through `$param4` (mixed, optional): Values to substitute in translated text

**Returns:** (string) Translated message

**Usage:**
```php
AdiantiCoreTranslator::translate('Record saved successfully');
// May return: "Registro salvo com sucesso" (if language is 'pt')

AdiantiCoreTranslator::translate('Hello, {1}!', 'John');
// Returns: "Hello, John!" (with parameter substitution)
```

---

## Bootstrap Pattern

Standard application initialization sequence:

```php
// 1. Start configuration
AdiantiApplicationConfig::start();

// 2. Load custom config if needed
AdiantiApplicationConfig::load([
    'database' => 'production',
    'debug' => false
]);

// 3. Apply configurations
AdiantiApplicationConfig::apply();

// 4. Set language if multilingual
AdiantiCoreTranslator::setLanguage('pt');

// 5. Run application
AdiantiCoreApplication::run(false);
```

---

## Related Documentation
- See 02_SERVICES.md for additional service initialization
- See 04_FORM_TRAITS.md for page/controller setup
- See 03_DATABASE_TRAITS.md for database initialization
