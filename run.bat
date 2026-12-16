@echo off
setlocal
cd /d "%~dp0"

echo [FloodGuard] Checking backend dependencies...
if not exist "backend\node_modules" (
    echo Installing backend dependencies...
    pushd "backend"
    call npm install
    if errorlevel 1 (
        echo Failed to install backend dependencies.
        popd
        exit /b 1
    )
    popd
)

echo [FloodGuard] Checking frontend dependencies...
if not exist "frontend\node_modules" (
    echo Installing frontend dependencies...
    pushd "frontend"
    call npm install
    if errorlevel 1 (
        echo Failed to install frontend dependencies.
        popd
        exit /b 1
    )
    popd
)

echo [FloodGuard] Starting Backend API server on http://localhost:5000 ...
start "FloodGuard Backend" cmd /k "cd /d "%~dp0backend" && npm start"

echo [FloodGuard] Starting Frontend Vite dev server on http://localhost:5173 ...
start "FloodGuard Frontend" cmd /k "cd /d "%~dp0frontend" && npm run dev"

echo [FloodGuard] Backend and Frontend windows launched.
endlocal