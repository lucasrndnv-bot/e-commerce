<?php
// public/index.php : point d'entrée unique
require __DIR__ . '/../vendor/autoload.php';

require_once __DIR__ . '/../app/models/categorie.php';

Flight::set('flight.views.path', __DIR__ . '/../app/views');

// Base SQLite
Flight::register('db', 'PDO', ['sqlite:' . __DIR__ . '/../data/shop.db'], function ($pdo) {
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
});

// Fonction de rendu commune
function page(string $vue, array $donnees = [], string $titre = 'Accueil'): void
{
    $categories = liste_categories();

    Flight::render('partials/header', ['categories' => $categories], 'header');
    Flight::render('partials/footer', [], 'footer');
    Flight::render($vue, $donnees, 'contenu');
    Flight::render('layout', ['titre' => $titre]);
}

Flight::route('/', function () {
    page('home', [], 'Accueil');
});

Flight::start();