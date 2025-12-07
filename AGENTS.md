# Agent Guidelines for Helpdesk

This repository uses the Adianti Framework (PHP 8.x) and follows its MVC conventions. These notes are intended for GPT Codex and other agentic IDEs working in this codebase.

## Scope
These instructions apply to the entire repository unless a nested `AGENTS.md` overrides them.

## General conventions
- Keep changes inside application code (`app/`, `rest/`, `lib/`) and avoid editing generated or vendored code (`vendor/`, `lib/adianti/*`) unless absolutely necessary.
- Follow Adianti naming patterns: controllers end with `Form`, `List`, `View`, or `Dashboard`; services end with `Service`; models extend `TRecord` and define `TABLENAME`, `PRIMARYKEY`, and `DATABASE` constants.
- Do not commit environment-specific files such as `*.db`, `.env`, or `app/config/*.local.php`.
- Prefer PHP 8 syntax and Bootstrap 5 conventions to match the existing stack.

## Testing and validation
- There is no automated test suite. When modifying PHP files, run syntax checks on touched files using `php -l path/to/file.php`.
- If you add Composer dependencies, run `composer install` to update the lockfile.

## Documentation and communication
- When summarizing work, include a short list of changes and the checks you ran.
- If you alter menus or routes, note which XML menu files were touched (`menu*.xml`).

## Project setup hints
- Application config lives in `app/config/` (e.g., `application.php`, `permission.php`).
- Entry points: `index.php` (web), `engine.php` (AJAX), `cmd.php` (CLI).
- Static assets and templates reside under `app/templates/` and `app/images/`.
