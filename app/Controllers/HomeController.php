<?php
namespace App\Controllers;

use Flight;

class HomeController
{
    public function index(): void
    {
        Flight::render('home', ['title' => 'Coopérative de livraison à moto']);
    }
}
