<?php
function get_last_infos () {
   $fichier = __DIR__ . '/data/articles.json';

if (!file_exists($fichier)){
    return [];
}

$content_json = file_get_contents($fichier);

$infos = json_decode($content_json, true);

return is_array($infos) ? $infos : [];

}

function get_categories() {
    $fichier = __DIR__ . '/data/categories.json';
    if (!file_exists($fichier)) {
        return [];
    }
    $contenu_json = file_get_contents($fichier);
    $categories = json_decode($contenu_json, true);
    return is_array($categories) ? $categories : [];
}