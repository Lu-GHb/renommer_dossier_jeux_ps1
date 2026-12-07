@echo off
setlocal DisableDelayedExpansion
chcp 65001 >nul
cd /d "%~dp0"

echo ============================================
echo  Renommage des dossiers selon le nom du .cue
echo ============================================
echo.

for /d %%D in (*) do call :process "%%D"

echo.
echo Termine.
pause
exit /b

:process
set "folder=%~1"
set "cue="
for %%F in ("%~1\*.cue") do if not defined cue set "cue=%%~nF"
if not defined cue echo [IGNORE] "%folder%" : aucun fichier .cue trouve & exit /b
if /i "%cue%"=="%folder%" echo [OK] "%folder%" : deja correct & exit /b
if exist "%cue%\" echo [CONFLIT] "%folder%" : un dossier "%cue%" existe deja & exit /b
ren "%folder%" "%cue%"
if errorlevel 1 (echo [ERREUR] "%folder%" : renommage impossible) else (echo [RENOMME] "%folder%" =^> "%cue%")
exit /b
