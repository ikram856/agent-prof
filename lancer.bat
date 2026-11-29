@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Serveur MEHDI 2.0
where node >nul 2>nul || (echo Node.js n'est pas installe : telecharge-le sur https://nodejs.org puis relance. & pause & exit /b)
if not exist node_modules (
  echo Premier lancement : installation des modules...
  call npm install --omit=dev
)
if not exist .env (
  copy .env.example .env >nul
  echo.
  echo *** Fichier .env cree. Ouvre-le et colle ta cle Gemini apres GEMINI_API_KEY= puis relance. ***
  echo.
)
echo Ouvre http://localhost:3000 dans le navigateur.
node server.mjs
pause
