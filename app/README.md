# NEWYOU internal PHP framework

This is a lightweight, dependency-free application structure for **new and gradually migrated features**.

It is intentionally not a Laravel migration. The current application remains PHP + PDO + MySQL and continues to run through its existing page URLs.

## Structure

- `Core/Request.php` — wraps request method, path, query values, form values and uploaded files.
- `Core/Response.php` — creates HTML, JSON and redirect responses.
- `Core/Router.php` — registers GET/POST routes and dispatches requests, including simple `{parameter}` path segments.
- `Core/View.php` — renders PHP templates from `app/Views`.
- `Controllers/` — request handling; keep controllers small.
- `Services/` — business rules and workflows.
- `Repositories/` — database queries using the existing PDO connection.
- `Views/` — presentation templates.
- `routes/` — route registration.

## Basic usage

A future feature entry point can start with:

```php
<?php
require_once __DIR__ . '/app/bootstrap.php';

use App\Core\Request;
use App\Core\Response;
use App\Core\Router;

$router = new Router();

$router->get('/example', static function (Request $request): Response {
    require_permission('dashboard.view');

    return Response::html('<h1>NEWYOU example</h1>');
});

$router->post('/example', static function (Request $request): Response {
    require_permission('members.create');
    // Validate input and call a service. Existing CSRF enforcement remains active.
    return Response::json(['success' => true]);
});

$router->dispatch(Request::fromGlobals())->send();
```

The existing `require_permission()` function must be used for every protected page and action. Do not rely on hiding buttons in the UI. State-changing routes must remain POST and pass the existing central CSRF protection.

## Rules for new features

1. Keep controllers focused on HTTP input/output.
2. Put business rules in services.
3. Put prepared PDO queries in repositories.
4. Keep templates in Views and escape output with `htmlspecialchars()`.
5. Use `Response::json()` for JSON responses and `Response::redirect()` for redirects.
6. Do not duplicate authentication, permission, CSRF, flash-message or database helpers. Reuse the established helpers in `includes/`.
7. Do not change existing routes, database tables, uploads or workflows as part of scaffolding.
8. Additive database migrations belong in `database-uploads/migrations/` and require a backup and review before application.

## Migration approach

New features may use this structure immediately. Existing pages should be moved one feature at a time, only after their behavior, role permissions, CSRF handling, URL contracts and UI have been tested. Keep the current root-level entry points working throughout the migration.
