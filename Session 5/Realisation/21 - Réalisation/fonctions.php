<?php

function get_movies(string $file = __DIR__ . '/data/movies.json'): array
{
    if (!is_readable($file)) {
        return [];
    }

    $json = file_get_contents($file);
    $movies = json_decode($json, true);

    return is_array($movies) ? $movies : [];
}

function filter_movies(array $movies, ?string $status = null, ?string $genre = null, ?string $search = null): array
{
    $status = trim((string) $status);
    $genre = trim((string) $genre);
    $search = function_exists('mb_strtolower')
        ? mb_strtolower(trim((string) $search), 'UTF-8')
        : strtolower(trim((string) $search));

    return array_values(array_filter($movies, function (array $movie) use ($status, $genre, $search): bool {
        if ($status !== '' && ($movie['status'] ?? '') !== $status) {
            return false;
        }

        if ($genre !== '' && ($movie['genre'] ?? '') !== $genre) {
            return false;
        }

        if ($search !== '') {
            $title = function_exists('mb_strtolower')
                ? mb_strtolower((string) ($movie['title'] ?? ''), 'UTF-8')
                : strtolower((string) ($movie['title'] ?? ''));
            if (!str_contains($title, $search)) {
                return false;
            }
        }

        return true;
    }));
}
