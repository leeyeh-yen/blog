@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if not errorlevel 1 (
  set "BLOG_NODE=node"
) else (
  set "BLOG_NODE=%USERPROFILE%\.local\opt\nodejs\node.exe"
)
if not exist "%BLOG_NODE%" if not "%BLOG_NODE%"=="node" (
  echo Node.js was not found. Please install Node.js and try again.
  pause
  exit /b 1
)
powershell -NoProfile -Command "try { $r = Invoke-WebRequest 'http://127.0.0.1:4174/' -UseBasicParsing -TimeoutSec 2; if ($r.StatusCode -eq 200 -and $r.Content.Contains('csrf-token')) { exit 0 }; exit 1 } catch { exit 1 }"
if not errorlevel 1 (
  start "" "http://127.0.0.1:4174/"
  exit /b 0
)
echo Starting blog admin: http://127.0.0.1:4174/
echo Keep this window open while using the admin.
start "" "http://127.0.0.1:4174/"
"%BLOG_NODE%" "%~dp0admin\server.mjs"
echo The admin has stopped. See the message above for details.
pause
