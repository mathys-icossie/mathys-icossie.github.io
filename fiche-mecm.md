# Diagnostic d’un déploiement d’application avec MECM

Mathys Icossie · Fiche de laboratoire · Windows 11 · Configuration Manager 2509

## Recueillir les faits

Identifier le poste de test, la version attendue, l’heure, l’action demandée et le message exact. Distinguer une installation proposée d’une désinstallation obligatoire. Vérifier le périmètre avant toute relance.

## Choisir le contrôle adapté

| Symptôme | Premier contrôle | Indice à recueillir |
|---|---|---|
| Application absente du Centre logiciel | Regroupement ciblé, déploiement et récupération de la stratégie | Présence du poste dans le regroupement et action prévue |
| Téléchargement bloqué | Distribution du contenu et groupe de limites | Contenu disponible sur le point de distribution associé |
| Échec d’installation ou de désinstallation | AppEnforce.log | Heure, programme et code de sortie |
| Application présente mais non détectée | AppDiscovery.log | Règle, révision, chemin et version réelle |
| État inattendu | AppIntentEval.log | État attendu, applicabilité et exigences |

## Exemple traité en laboratoire

La désinstallation MSI de 7-Zip 26.04 a échoué avec le code 1605. J’ai comparé le ProductCode de la commande avec celui de l’application installée. Une erreur de transcription expliquait l’échec sur ce poste. Après correction, la console indiquait une opération réussie.

## Validation et transmission

Comparer le résultat sur le poste, le journal et l’état remonté dans la console. L’absence d’un fichier à un chemin donné ne suffit pas à prouver une désinstallation complète. Si le doute persiste, joindre au ticket les observations, la version, l’heure et les extraits utiles après anonymisation.

## Références Microsoft consultées le 21 décembre 2026

- [Journaux Configuration Manager](https://learn.microsoft.com/fr-fr/intune/configmgr/core/plan-design/hierarchy/log-files)
- [Codes Windows Installer](https://learn.microsoft.com/fr-fr/windows/win32/msi/error-codes)
