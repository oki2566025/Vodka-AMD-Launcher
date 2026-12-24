@echo off
setlocal
cd /d "%~dp0\larp"
REM ============================================================
REM PASSER LA CINEMATIQUE D'INTRODUCTION
REM Pour activer : conserver les trois lignes ci-dessous.
REM Pour desactiver : ajouter REM devant ces trois lignes.
REM ============================================================

set "LARP_SKIP_INTRO=1"
set "LARP_SKIP_BINK=1"
REM Edition diagnostics only: vodka-launcher.exe builds LARP_OWNED from launcher-config.json.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0larp\Resolve-LarpEdition.ps1" -DiagnosticOnly
start "" vodka-launcher.exe -- -skipToIIS
exit /b