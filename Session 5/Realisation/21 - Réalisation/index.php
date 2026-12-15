<?php

function get_movies()
{
    $file = __DIR__ . '/data/movies.json';

    if (!file_exists($file)) {
        return 'pas de fichier';
    }

    $content = file_get_contents($file);
    $movies = json_decode($content, true);

    return $movies;
}

$movies = get_movies();

require 'index-template.php';
