<?php

declare(strict_types=1);

require_once __DIR__ . '/../app/Core/Request.php';
require_once __DIR__ . '/../app/Core/Response.php';
require_once __DIR__ . '/../app/Core/Router.php';

use App\Core\Request;
use App\Core\Response;
use App\Core\Router;

$router = new Router();

$router->get('/health', static fn (Request $request): Response => Response::json([
    'success' => true,
    'method' => $request->method(),
]));

$router->get('/members/{memberId}', static function (Request $request, array $params): Response {
    return Response::json(['member_id' => $params['memberId']]);
});

$health = $router->dispatch(new Request('GET', '/health'));
if ($health->status() !== 200 || json_decode($health->body(), true)['success'] !== true) {
    throw new RuntimeException('GET route smoke test failed.');
}

$member = $router->dispatch(new Request('GET', '/members/42'));
if ($member->status() !== 200 || json_decode($member->body(), true)['member_id'] !== '42') {
    throw new RuntimeException('Route parameter smoke test failed.');
}

$notFound = $router->dispatch(new Request('GET', '/missing'));
if ($notFound->status() !== 404) {
    throw new RuntimeException('404 smoke test failed.');
}

$methodNotAllowed = $router->dispatch(new Request('POST', '/health'));
if ($methodNotAllowed->status() !== 405) {
    throw new RuntimeException('405 smoke test failed.');
}

echo "Framework smoke tests passed.\n";
