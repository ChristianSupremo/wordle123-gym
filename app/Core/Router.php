<?php

declare(strict_types=1);

namespace App\Core;

final class Router
{
    /** @var array<int, array{method:string,path:string,handler:callable}> */
    private array $routes = [];

    public function get(string $path, callable $handler): void
    {
        $this->add('GET', $path, $handler);
    }

    public function post(string $path, callable $handler): void
    {
        $this->add('POST', $path, $handler);
    }

    public function add(string $method, string $path, callable $handler): void
    {
        $this->routes[] = [
            'method' => strtoupper($method),
            'path' => self::normalizePath($path),
            'handler' => $handler,
        ];
    }

    public function dispatch(Request $request): Response
    {
        $pathMatched = false;

        foreach ($this->routes as $route) {
            $params = $this->matchPath($route['path'], $request->path());
            if ($params === null) {
                continue;
            }

            $pathMatched = true;

            if ($route['method'] !== $request->method()) {
                continue;
            }

            $result = ($route['handler'])($request, $params);
            return $result instanceof Response ? $result : Response::html((string) ($result ?? ''));
        }

        if ($request->expectsJson()) {
            return Response::json([
                'success' => false,
                'message' => $pathMatched ? 'Method not allowed.' : 'Page not found.',
            ], $pathMatched ? 405 : 404);
        }

        return Response::html(
            $pathMatched ? 'Method not allowed.' : 'Page not found.',
            $pathMatched ? 405 : 404
        );
    }

    private function matchPath(string $pattern, string $path): ?array
    {
        $expected = $pattern === '/' ? [] : explode('/', trim($pattern, '/'));
        $actual = $path === '/' ? [] : explode('/', trim($path, '/'));

        if (count($expected) !== count($actual)) {
            return null;
        }

        $params = [];

        foreach ($expected as $index => $segment) {
            if (preg_match('/^\{([A-Za-z_][A-Za-z0-9_]*)\}$/', $segment, $matches)) {
                $params[$matches[1]] = rawurldecode($actual[$index]);
                continue;
            }

            if ($segment !== $actual[$index]) {
                return null;
            }
        }

        return $params;
    }

    private static function normalizePath(string $path): string
    {
        $path = '/' . trim($path, '/');
        return $path === '//' ? '/' : rtrim($path, '/') ?: '/';
    }
}
