<?php

$dossierQr = 'C:/medical-data/qrcodes/';
$nomFichier =$_GET['fichier'] ?? '';

if (!preg_match('/^[a-zA-Z0-9-]+\.png$/', $nomFichier)) {
    http_response_code(400);
    echo 'Nom de fichier invalide.';
    exit;
}

$cheminFichier = $dossierQr .$nomFichier;

if(!is_file($cheminFichier))
{
    http_response_code(404);
    echo 'QR CODE INTROVABLE';
    exit;
}
header('Content-Type: image/png');
header('Content-Length:' . filesize($cheminFichier));

readfile($cheminFichier);

?>