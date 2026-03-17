# scripts/lint-model.ps1
param (
    # Valeurs par défaut pratiques pour le dev en local
    [string]$ModelPath = ".\MonProjet.pbip\.SemanticModel",
    [string]$BpaRulesPath = ".\bpa-rules.json"
)

Write-Host "Vérification des prérequis..."

# 1. Sécurité : Vérifier si le projet Power BI existe
if (-not (Test-Path $ModelPath)) {
    Write-Error "Le modèle Power BI est introuvable au chemin : $ModelPath"
    exit 1
}

# 2. Sécurité : Vérifier si le fichier de règles existe
if (-not (Test-Path $BpaRulesPath)) {
    Write-Warning "Aucun fichier de règles trouvé au chemin : $BpaRulesPath"
    Write-Warning "Le Linting est ignoré car il n'y a pas de règles à vérifier."
    # On quitte avec un code 0 pour ne pas bloquer la PR si on a volontairement pas de règles
    exit 0 
}

Write-Host "Lancement du Linting (Best Practice Analyzer)..."

# On appelle Tabular Editor
TabularEditor $ModelPath -A $BpaRulesPath -V

if ($LASTEXITCODE -ne 0) {
    Write-Error "Le Linting a échoué. Corrigez les erreurs BPA ci-dessus."
    exit 1
}

Write-Host "Linting terminé avec succès !"
exit 0
