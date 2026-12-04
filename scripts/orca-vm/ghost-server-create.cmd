@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0ghost-server-create.ps1" %*
