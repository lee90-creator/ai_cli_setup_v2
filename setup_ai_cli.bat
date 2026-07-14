@echo off
chcp 65001 >nul
echo PowerShell로 설치 도우미를 시작합니다 ...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup_ai_cli.ps1"
echo.
pause
