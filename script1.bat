@echo off
setlocal

echo ============================================
echo TaskFlow - Create workshop branches from steps
echo ============================================

REM ---- Checks
if not exist "steps\" (
  echo ERROR: steps folder not found
  exit /b 1
)
if not exist "backend\" (
  echo ERROR: backend folder not found
  exit /b 1
)

REM ---- Ensure git repo
if not exist ".git\" (
  git init
  git add .
  git commit -m "initial commit"
)

REM ---- Ensure clean working tree
for /f "delims=" %%A in ('git status --porcelain') do (
  echo ERROR: Working tree not clean. Commit/stash or reset first.
  exit /b 1
)

REM ---- Ensure main
git checkout -B main >nul 2>nul

REM ---- Loop step directories safely using DIR
for /f "delims=" %%S in ('dir /b /ad "steps\step-*" 2^>nul') do (
  call :MAKE_BRANCH "%%S"
)

git checkout main >nul 2>nul

echo Done. Branches:
git branch --list "step-*"

endlocal
exit /b 0

:MAKE_BRANCH
set STEP_DIR=%~1
set BRANCH=%~1

echo.
echo Creating branch %BRANCH% ...

git checkout main >nul 2>nul

REM delete if exists (ignore errors)
git branch -D %BRANCH% >nul 2>nul

git checkout -b %BRANCH% >nul 2>nul

REM Copy step content into repo root
xcopy "steps\%STEP_DIR%\*" ".\" /E /Y /I /Q >nul

git add -A >nul 2>nul
git commit -m "workshop: %BRANCH%" >nul 2>nul

exit /b 0
