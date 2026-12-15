<?php
function liste_categories(): array
{
    $stmt = Flight::db()->query('SELECT id, nom FROM categorie ORDER BY id');
    return $stmt->fetchAll();
}