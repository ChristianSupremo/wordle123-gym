<?php

declare(strict_types=1);

namespace App\Core;

use RuntimeException;

final class View
{
    public static function render(string $name, array $data = []): string
    {
        $name = trim($name, '/');

        if ($name === '' || str_contains($name, '..') || !preg_match('/^[A-Za-z0-9_\/-]+$/', $name)) {
            throw new RuntimeException('Invalid view name.');
        }

        $file = dirname(__DIR__) . '/Views/' . $name . '.php';

        if (!is_file($file)) {
            throw new RuntimeException('View not found: ' . $name);
        }

        extract($data, EXTR_SKIP);

        ob_start();
        require $file;
        return (string) ob_get_clean();
    }
}
