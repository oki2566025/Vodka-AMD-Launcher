@echo off
setlocal
cd /d "%~dp0\larp"
set "LARP_MESH_INDIRECT_SPLIT=4"
set "LARP_MESH_WIDE=2"
set "LARP_MESH_HALF_CHUNKS=0"
if /i "%~1"=="eight" set "LARP_MESH_HALF_CHUNKS=1"
if /i "%~1"=="four" set "LARP_MESH_WIDE=0"
if /i "%~1"=="paired" set "LARP_MESH_WIDE=1"
set "LARP_AMBIENT_STABLE=1"
set "LARP_AMBIENT_TINTED_FILL=1"
set "LARP_UNDERWATER_GUARD=1"
set "LARP_NVIDIA_MATERIAL_FLICKER=1"
set "LARP_LOCAL_SHADOW_ISOLATION=1"

REM ============================================================
REM PASSER LA CINEMATIQUE D'INTRODUCTION
REM Pour activer : conserver les trois lignes ci-dessous.
REM Pour desactiver : ajouter REM devant ces trois lignes.
REM ============================================================

set "LARP_SKIP_INTRO=1"
set "LARP_SKIP_BINK=1"
REM Edition diagnostics only: vodka-launcher.exe builds LARP_OWNED from launcher-config.json.
REM Wide/Mesh graphics flags above are unchanged.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0larp\Resolve-LarpEdition.ps1" -DiagnosticOnly
start "" vodka-launcher.exe -- -skipToIIS
exit /b
