@echo off
setlocal EnableDelayedExpansion
title AVIS-DATALAKE :: REF-FORM UPLINK DISPATCHER
cd /d "%~dp0"
if /I "%~1"=="-h" goto :USAGE
if /I "%~1"=="--help" goto :USAGE

set "TARGET_URL=https://cron.iblogger.org/AVIS-DATALAKE/avis.php"
set "TMP_RESP=%TEMP%\avis_ref_response_%RANDOM%.html"

set "REF_TITLE=%~1"
if not defined REF_TITLE set "REF_TITLE=AVIS_Studio_Test_Ref"

set "REF_PROJECT=%~2"
if not defined REF_PROJECT set "REF_PROJECT=Mercwar AVIS Workspace"

set "REF_ROLE=%~3"
if not defined REF_ROLE set "REF_ROLE=AVIS Header/Body Build Engine"

set "REF_STACK=%~4"
if not defined REF_STACK set "REF_STACK=Vanilla JS / HTML5 / JSON"

set "REF_DIRS=%~5"
if not defined REF_DIRS set "REF_DIRS=/VERSION 1/, /VERSION 2/, /VERSION 3/, /dl/, /SYMBOLIC/, /GEMINI/"

set "REF_AIDL=%~6"
if not defined REF_AIDL set "REF_AIDL=https://githubusercontent.com"

set "REF_PAYLOAD=%~7"
if not defined REF_PAYLOAD set "REF_PAYLOAD=/* AIFVS-HEADER @id: NODE-FETCH-002 @path: /dl/nodeFetch.js @version: 1.0.0 @deps: [CORE-LOOP-001] @exports: loadDatalakeNode(nodeId) -> Promise @schema: {} */"

set "JSON_BODY={\"method\":\"add\",\"form_id\":\"REF-form\",\"file\":{\"title\":\"!REF_TITLE!\"},\"owner\":{\"id\":\"mercwar\",\"email\":\"mercwar01@hotmail.com\"},\"tracking\":{\"uuid\":\"550e8400-e29b-41d4-a716-446655440000\",\"version\":\"v1.0.0\"},\"home\":{\"payload_content\":\"!REF_PAYLOAD!\"},\"ref\":{\"type\":\"AVIS-REF\",\"aidl_file\":\"!REF_AIDL!\",\"projectName\":\"!REF_PROJECT!\",\"windowRole\":\"!REF_ROLE!\",\"targetStack\":\"!REF_STACK!\",\"directories\":\"!REF_DIRS!\"}}"

dc2url -v -X POST -H "Content-Type: application/json" -d "!JSON_BODY!" -o "!TMP_RESP!" "!TARGET_URL!"
set "EXIT_CODE=!errorlevel!"

if !EXIT_CODE! neq 0 (
    echo [FAILED] Exit Code: !EXIT_CODE!
)

if exist "!TMP_RESP!" (
    type "!TMP_RESP!"
    echo.
    del /f /q "!TMP_RESP!" >nul 2>nul
)

endlocal
exit /b 0

:USAGE
echo Usage: %~nx0 [title] [projectName] [windowRole] [targetStack] [directories] [aidl_file] [payload_content]
endlocal
exit /b 0