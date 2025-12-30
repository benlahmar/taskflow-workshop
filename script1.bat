@echo off
setlocal enabledelayedexpansion

echo ============================================
echo TaskFlow - Creation des branches pedagogiques
echo ============================================

:: Vérifications de base
if not exist steps (
    echo ❌ Dossier "steps" introuvable.
    echo Lancez ce script a la racine du projet.
    exit /b 1
)

if not exist backend (
    echo ❌ Dossier "backend" introuvable.
    echo Lancez ce script a la racine du projet.
    exit /b 1
)

:: Initialiser Git si besoin
if not exist .git (
    echo 📦 Initialisation du depot Git
    git init
    git add .
    git commit -m "chore: initial TaskFlow workshop skeleton"
)

:: Vérifier que le working tree est propre
git status --porcelain > temp_git_status.txt
set /p STATUS=<temp_git_status.txt
del temp_git_status.txt

if not "%STATUS%"=="" (
    echo ❌ Le working tree n'est pas propre.
    echo Committez ou stash avant de continuer.
    exit /b 1
)

:: S'assurer que la branche main existe
git branch --show-current > temp_branch.txt
set /p CURRENT_BRANCH=<temp_branch.txt
del temp_branch.txt

if "%CURRENT_BRANCH%"=="master" (
    git branch -m main
)

if not "%CURRENT_BRANCH%"=="main" (
    git checkout -B main
)

:: Boucle sur les steps
for /d %%S in (steps\step-*) do (

    set STEP_NAME=%%~nxS
    echo.
    echo 🌿 Creation de la branche !STEP_NAME!

    git checkout main

    :: Supprimer la branche si elle existe deja
    git branch --list !STEP_NAME! > temp_branch_check.txt
    set /p EXISTS=<temp_branch_check.txt
    del temp_branch_check.txt

    if not "!EXISTS!"=="" (
        git branch -D !STEP_NAME!
    )

    git checkout -b !STEP_NAME!

    :: Copier le contenu du step vers la racine
    xcopy %%S\* .\ /E /Y /Q > nul

    git add -A
    git commit -m "workshop: !STEP_NAME!"
)

git checkout main

echo.
echo ✅ Branches creees avec succes :
git branch --list "step-*"

echo.
echo 👉 Conseil formation :
echo git checkout step-01-prompt
echo puis avancez atelier par atelier.

endlocal
