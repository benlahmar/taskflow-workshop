# ------------------------------------------------------------
# create-branches-from-steps.ps1
# Usage:
#   cd taskflow
#   powershell -ExecutionPolicy Bypass -File create-branches-from-steps.ps1
# ------------------------------------------------------------

$ErrorActionPreference = "Stop"

Write-Host "=== TaskFlow – Création des branches pédagogiques ==="

# Vérifications
if (-Not (Test-Path "steps")) {
    Write-Error "❌ Dossier 'steps/' introuvable. Lance le script à la racine du projet."
}

if (-Not (Test-Path "backend")) {
    Write-Error "❌ Dossier 'backend/' introuvable. Lance le script à la racine du projet."
}

# Init git si nécessaire
if (-Not (Test-Path ".git")) {
    Write-Host "📦 Initialisation du repo Git"
    git init | Out-Null
    git add .
    git commit -m "chore: initial TaskFlow workshop skeleton" | Out-Null
}

# Vérifier working tree propre
$status = git status --porcelain
if ($status) {
    Write-Error "❌ Le working tree n'est pas propre. Commit ou stash avant de continuer."
}

# S'assurer d'être sur main
$currentBranch = git branch --show-current
if (-Not $currentBranch) {
    git checkout -b main | Out-Null
}
elseif ($currentBranch -eq "master") {
    git branch -m main
}
elseif ($currentBranch -ne "main") {
    git checkout main | Out-Null
}

# Fonction pour copier le contenu d'un step vers la racine
function Apply-Step($stepDir) {
    Write-Host "➡️ Application de $stepDir"
    Get-ChildItem $stepDir -Recurse | ForEach-Object {
        $target = $_.FullName.Replace("$stepDir\", "")
        if (-Not $_.PSIsContainer) {
            $dest = Join-Path (Get-Location) $target
            $destDir = Split-Path $dest
            if (-Not (Test-Path $destDir)) {
                New-Item -ItemType Directory -Path $destDir | Out-Null
            }
            Copy-Item $_.FullName $dest -Force
        }
    }
    git add -A
}

# Création des branches
Get-ChildItem "steps" -Directory | Sort-Object Name | ForEach-Object {

    $branchName = $_.Name
    Write-Host ""
    Write-Host "🌿 Création de la branche $branchName"

    git checkout main | Out-Null

    # Supprimer la branche si elle existe déjà
    $exists = git branch --list $branchName
    if ($exists) {
        git branch -D $branchName | Out-Null
    }

    git checkout -b $branchName | Out-Null

    Apply-Step $_.FullName

    git commit -m "workshop: $branchName" | Out-Null
}

git checkout main | Out-Null

Write-Host ""
Write-Host "✅ Branches créées avec succès :"
git branch --list "step-*"
Write-Host ""
Write-Host "👉 Conseil formation : démarrez sur step-01-prompt puis avancez étape par étape."
