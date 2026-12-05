<?php

declare(strict_types=1);

namespace App\Controller;

use App\Database;
use App\repositories\RecipeRepository;

final class DefaultController extends AppController
{
    public function index(): void
    {
        $this->render('home', [
            'pageTitle' => 'Moja aplikacja',
        ]);
    }

    public function planner(): void
    {
        $this->render('planner', ['pageTitle' => 'Planer']);
    }

    public function recipes(): void
    {
        $repository = new RecipeRepository((new Database())->connect());

        $this->render('recipes', [
            'pageTitle' => 'Przepisy',
            'recipes' => $repository->findAll(),
        ]);
    }

    public function pantry(): void
    {
        $this->render('pantry', ['pageTitle' => 'Spiżarnia']);
    }

    public function shopping(): void
    {
        $this->render('shopping', ['pageTitle' => 'Lista zakupów']);
    }

    public function account(): void
    {
        $this->render('user-account', ['pageTitle' => 'Konto użytkownika']);
    }

    public function settings(): void
    {
        $this->render('settings', ['pageTitle' => 'Ustawienia']);
    }

    public function recipeAdd(): void
    {
        $this->render('recipe-add', ['pageTitle' => 'Dodaj przepis']);
    }

    public function notFound(): void
    {
        $this->render('not-found', [
            'pageTitle' => 'Nie znaleziono strony',
        ]);
    }
}