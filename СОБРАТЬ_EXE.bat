@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Установка компонентов Electron...
call npm install
if errorlevel 1 (echo Ошибка установки. Проверь интернет и Node.js. & pause & exit /b 1)
echo Сборка установщика NEON ULTRA...
call npm run build:win
if errorlevel 1 (echo Ошибка сборки. & pause & exit /b 1)
echo Готово! Ищи установщик в папке dist.
pause
