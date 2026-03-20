@echo off


echo [1/2] Starting server...
start cmd /k "cd backend && npm run dev"

timeout /t 3 /nobreak >nul

echo [2/2] Starting client...
start cmd /k "cd frontend && npm run dev"

echo.
echo Backend:   http://localhost:5000
echo Frontend: http://localhost:5173
