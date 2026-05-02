@echo off
REM ==========================================
REM SCRIPT POUR LANCER DJANGO + NGROK AVEC ENV
REM ==========================================

REM Chemin du projet (à adapter si besoin)
SET PROJECT_DIR=C:\Users\OGOUSSAN\galaxy_elite_system
cd /d %PROJECT_DIR%

REM ==============================
REM 1️⃣ Création fichier .env si inexistant
REM ==============================
IF NOT EXIST ".env" (
    echo DEBUG=True > .env
    echo ALLOWED_HOSTS=127.0.0.1,localhost >> .env
    echo Fichier .env créé avec succès !
)

REM ==============================
REM 2️⃣ Installer django-environ si non installé
REM ==============================
call venv\Scripts\activate.bat
pip show django-environ >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo Installation de django-environ...
    pip install django-environ
)

REM ==============================
REM 3️⃣ Lancer Django sur le port 8000
REM ==============================
start cmd /k "python manage.py runserver 0.0.0.0:8000"

REM Attendre 2 secondes pour que Django démarre
timeout /t 2 >nul

REM ==============================
REM 4️⃣ Lancer ngrok sur le port 8000
REM ==============================
start cmd /k "ngrok http 8000"
