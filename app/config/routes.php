<?php
use App\Controllers\HomeController;
use App\Controllers\TourneeController;

Flight::route('GET /', [HomeController::class, 'index']);
Flight::route('GET /tournees/create', [TourneeController::class, 'createForm']);
