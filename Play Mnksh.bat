@echo off
start "Mnksh server" /min powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server.ps1"
