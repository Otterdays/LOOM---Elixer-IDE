@echo off
echo Starting Loom...
cd /d "%~dp0"
call mix deps.get
call mix compile
if errorlevel 1 (pause & exit /b 1)
call mix run --no-halt
pause
