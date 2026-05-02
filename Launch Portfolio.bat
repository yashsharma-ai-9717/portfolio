@echo off
setlocal
title Yash Sharma Portfolio Launcher

set "PORT=4173"
set "SITE_DIR=%~dp0"
set "BUNDLED_PY=C:\Users\Yash Sharma\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe"
set "PYTHON_CMD="
cd /d "%SITE_DIR%"

echo.
echo ==========================================
echo   Yash Sharma 3D Portfolio Launcher
echo ==========================================
echo.
echo Starting local server...

if exist "%BUNDLED_PY%" (
  "%BUNDLED_PY%" -c "import sys" >nul 2>nul && set "PYTHON_CMD=%BUNDLED_PY%"
)

if not defined PYTHON_CMD (
  where python >nul 2>nul
  if %errorlevel%==0 (
    python -c "import sys" >nul 2>nul && set "PYTHON_CMD=python"
  )
)

if not defined PYTHON_CMD (
  where py >nul 2>nul
  if %errorlevel%==0 (
    py -c "import sys" >nul 2>nul && set "PYTHON_CMD=py"
  )
)

if not defined PYTHON_CMD goto open_file

echo Using Python:
echo %PYTHON_CMD%
echo.
echo If port %PORT% is already running, this will just open the site.
start "Yash Portfolio Server" /min "%PYTHON_CMD%" -m http.server %PORT% --bind 127.0.0.1
goto open_site

:open_site
echo Waiting for the local server...
for /l %%i in (1,1,10) do (
  powershell -NoProfile -Command "try { $r = Invoke-WebRequest -UseBasicParsing -TimeoutSec 1 'http://127.0.0.1:%PORT%/index.html'; if ($r.StatusCode -eq 200) { exit 0 } } catch { exit 1 }" >nul 2>nul
  if not errorlevel 1 goto server_ready
  timeout /t 1 /nobreak >nul
)

echo Local server did not respond. Opening the portfolio file directly.
if exist "%SITE_DIR%Yash-Sharma-Portfolio-Complete.html" (
  start "" "%SITE_DIR%Yash-Sharma-Portfolio-Complete.html"
) else (
  start "" "%SITE_DIR%index.html"
)
goto done

:server_ready
start "" "http://127.0.0.1:%PORT%/index.html"
echo Portfolio opened at:
echo http://127.0.0.1:%PORT%/index.html
echo.
echo You can close the minimized "Yash Portfolio Server" window to stop the local server.
goto done

:open_file
echo Working Python was not found. Opening the HTML file directly instead.
echo The site will still open, but local-server URLs like 127.0.0.1 will not work until Python is available.
if exist "%SITE_DIR%Yash-Sharma-Portfolio-Complete.html" (
  start "" "%SITE_DIR%Yash-Sharma-Portfolio-Complete.html"
) else (
  start "" "%SITE_DIR%index.html"
)

:done
echo.
pause
