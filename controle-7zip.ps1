# Controle local en lecture seule du fichier 7-Zip sous Windows.
# Exemple du lab MECM. Adapter le chemin en cas d'installation personnalisee.
$chemin = 'C:\Program Files\7-Zip\7zFM.exe'
if (Test-Path -LiteralPath $chemin -PathType Leaf -ErrorAction Stop) {
    (Get-Item -LiteralPath $chemin -ErrorAction Stop).VersionInfo.FileVersion
} else {
    'Fichier introuvable dans ce dossier'
}
