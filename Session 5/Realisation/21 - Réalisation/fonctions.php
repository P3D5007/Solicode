<?php

function get_movies() {
    $file = __DIR__ . '/data/movies.json';

    if (!file_exists($file)) {
        return [];
    }

    $json = file_get_contents($file);
    $movies = json_decode($json, true);

    return $movies;
}
