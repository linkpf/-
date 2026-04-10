@echo off
chcp 65001 >nul
cd "%~dp0"
powershell -ExecutionPolicy Bypass -File "convert.ps1"
pause