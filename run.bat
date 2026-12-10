@echo off
cd /d "%~dp0"
java -jar BankingApp.jar
if errorlevel 1 pause
