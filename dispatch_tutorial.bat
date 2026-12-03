@echo off
setlocal EnableDelayedExpansion
title AVIS-DATALAKE :: dc2url v1.1 REF-FORM UPLINK LAUNCHER
color 0B

echo.
echo ========================================================================
echo   AVIS-DATALAKE :: REF-FORM UPLINK LAUNCHER
echo ========================================================================
echo   [STATUS] Initializing telemetry dispatch...
echo.

:: --- Uplink Configuration Parameters ---
set "REF_TITLE=AVIS_Starmap_Live_Ref"
set "REF_PROJECT=Mercwar AVIS Datalake Starmap"
set "REF_ROLE=Full-Stack Web Module Forge"
set "REF_STACK=PHP 8.5 / Vanilla JS / HTML5 / CSS3 / JSON"
set "REF_DIRS=/forms/, /sections/, /dl/, /VERSION 1/, /SYMBOLIC/, /GEMINI/"
set "REF_AIDL=https://githubusercontent.com"
set "REF_PAYLOAD=/* AIFVS-HEADER @id: AVIS-STARMAP-INDEX @path: /index.php @version: 1.0.0 @deps: [AVIS-STYLE-MAIN, AVIS-PRELOAD-FORMS, AVIS-SCRIPT-CORE] @exports: renderStarMapConstellation() -> HTML @schema: {} */ /* AIFVS-HEADER @id: AVIS-REF-FORM @path: /forms/ref_form.php @version: 1.0.0 @deps: [AVIS-UI-BUTTONS, AVIS-SEC-TITLE, AVIS-SEC-OWNER, AVIS-SEC-TRACKING, AVIS-SEC-NOTES, AVIS-SEC-DATA] @exports: renderRefBlueprintForm() -> HTML @schema: {} */ /* AIFVS-HEADER @id: AVIS-SCRIPT-CORE @path: /script.js @version: 1.0.0 @deps: [AVIS-STARMAP-INDEX, AVIS-PRELOAD-FORMS] @exports: toggleStarModals() -> Void, handleClipboardJsonImportExport() -> Promise @schema: {} */"

echo   Target Ref : !REF_TITLE!
echo   Project    : !REF_PROJECT!
echo   Role       : !REF_ROLE!
echo   Stack      : !REF_STACK!
echo ------------------------------------------------------------------------
echo   [UPLINK] Calling AVIS...
echo.

call "%~dp0avis_ref_dispatch.bat" ^
  "!REF_TITLE!" ^
  "!REF_PROJECT!" ^
  "!REF_ROLE!" ^
  "!REF_STACK!" ^
  "!REF_DIRS!" ^
  "!REF_AIDL!" ^
  "!REF_PAYLOAD!"

set "EXIT_CODE=!errorlevel!"

echo.
echo ========================================================================
if !EXIT_CODE! equ 0 (
    color 0A
    echo   [SUCCESS] Transmission completed with exit code 0.
) else (
    color 0C
    echo   [ERROR] Transmission failed with exit code !EXIT_CODE!.
)
echo ========================================================================
echo.

endlocal & set "EXIT_CODE=%EXIT_CODE%"
pause
exit /b %EXIT_CODE%
