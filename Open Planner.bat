@echo off
setlocal
set "P=%~dp0index.html"
set "P=%P:\=/%"
set "URL=file:///%P%"
set "PROF=%~dp0browser-profile"

set "B=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%B%" set "B=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%B%" set "B=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
if not exist "%B%" set "B=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%B%" set "B=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"

if exist "%B%" (
  start "" "%B%" --app="%URL%" --user-data-dir="%PROF%" --window-size=1180,900 --no-first-run --no-default-browser-check
) else (
  start "" "%URL%"
)
endlocal
