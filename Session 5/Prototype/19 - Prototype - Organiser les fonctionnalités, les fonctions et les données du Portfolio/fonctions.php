<?php

function get_projects(): array
{
    $file = __DIR__ . '/data/projects.json';

    if (!file_exists($file)) {
        return [];
    }

    $json = file_get_contents($file);
    $projects = json_decode($json, true);

    return is_array($projects) ? $projects : [];
}

