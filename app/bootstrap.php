<?php

declare(strict_types=1);

/**
 * Entry point for new framework-style modules.
 *
 * Legacy pages should keep their existing includes until they are migrated
 * deliberately. This bootstrap reuses the project's established PDO,
 * authentication, authorization and CSRF helpers.
 */

spl_autoload_register(static function (string $class): void {
    $prefix = 'App\\';

    if (!str_starts_with($class, $prefix)) {
        return;
    }

    $relative = substr($class, strlen($prefix));
    $file = __DIR__ . '/' . str_replace('\\', '/', $relative) . '.php';

    if (is_file($file)) {
        require_once $file;
    }
});

require_once dirname(__DIR__) . '/config/db.php';
require_once dirname(__DIR__) . '/includes/functions.php';
