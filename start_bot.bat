@echo off
cd /d "%~dp0"

if not exist "venv\Scripts\python.exe" (
    echo Creating Python environment...
    py -3 -m venv venv
    if errorlevel 1 pause & exit /b 1
)

if not exist ".env" (
    copy ".env.example" ".env"
    echo.
    echo Edit .env and enter your BOT_TOKEN and OWNER_ID.
    notepad .env
    pause
    exit /b
)

echo Installing dependencies...
venv\Scripts\python.exe -m pip install -r requirements.txt

echo Starting PC Remote Bot...
venv\Scripts\python.exe bot.py

pause
