<?php
namespace App\Controllers;

use Flight;

class TourneeController
{
    public function createForm(): void
    {
        Flight::render('tournee/create', [
            'title' => 'Saisie d\'une tournée',
            'errors' => [],
            'values' => [],
        ]);
    }
}
