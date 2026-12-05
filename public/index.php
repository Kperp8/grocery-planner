<?php

declare(strict_types=1);

use App\Controller\DefaultController;
use App\Routing;

require_once dirname(__DIR__) . '/vendor/autoload.php';

$routing = new Routing();

$routing->get('/', DefaultController::class, 'index');
$routing->get('/planner', DefaultController::class, 'planner');
$routing->get('/recipes', DefaultController::class, 'recipes');
$routing->get('/pantry', DefaultController::class, 'pantry');
$routing->get('/shopping', DefaultController::class, 'shopping');
$routing->get('/account', DefaultController::class, 'account');
$routing->get('/settings', DefaultController::class, 'settings');
$routing->get('/recipe-add', DefaultController::class, 'recipeAdd');

$routeFound = $routing->dispatch(
    $_SERVER['REQUEST_METHOD'],
    $_SERVER['REQUEST_URI'],
);

if (!$routeFound) {
    http_response_code(404);
    (new DefaultController())->notFound();
}