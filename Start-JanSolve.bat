@echo off
setlocal
cd /d "%~dp0"
title JanSolve Server

echo ==================================================
echo   JanSolve - Civic & Community Problem Solver
echo ==================================================
echo.

where node >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Node.js was not found in PATH.
  echo Please install Node.js from https://nodejs.org/ and try again.
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo Installing server dependencies...
  call npm.cmd install
  if errorlevel 1 (
    echo [ERROR] Failed to install server dependencies.
    pause
    exit /b 1
  )
)

if not exist "client\node_modules" (
  echo Installing client dependencies...
  call npm.cmd --prefix client install
  if errorlevel 1 (
    echo [ERROR] Failed to install client dependencies.
    pause
    exit /b 1
  )
)

if not exist "client\dist\index.html" (
  echo Building JanSolve frontend...
  call npm.cmd run build
  if errorlevel 1 (
    echo [ERROR] Frontend build failed.
    pause
    exit /b 1
  )
)

powershell -NoProfile -Command "try { $r = Invoke-WebRequest -Uri 'http://localhost:4000/api/health' -UseBasicParsing -TimeoutSec 1; if ($r.StatusCode -eq 200) { exit 0 } else { exit 1 } } catch { exit 1 }"
if %errorlevel%==0 (
  echo JanSolve is already running at http://localhost:4000
  echo Opening in your browser...
  start "" "http://localhost:4000"
  timeout /t 2 >nul
  exit /b 0
)

echo Starting JanSolve server on http://localhost:4000 ...
echo Your browser will open automatically once ready.
echo Keep this window open while using JanSolve. Press Ctrl+C to stop.
echo.

start "" /b powershell -NoProfile -Command "for ($i=0; $i -lt 30; $i++) { try { $r = Invoke-WebRequest -Uri 'http://localhost:4000/api/health' -UseBasicParsing -TimeoutSec 1; if ($r.StatusCode -eq 200) { Start-Process 'http://localhost:4000'; break } } catch {}; Start-Sleep -Milliseconds 500 }"

node server/index.js
if errorlevel 1 (
  echo.
  echo [ERROR] Server stopped unexpectedly.
  pause
)
