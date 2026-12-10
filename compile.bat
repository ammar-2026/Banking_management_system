@echo off
cd /d "%~dp0"
if not exist classes mkdir classes
javac -encoding UTF-8 -cp "jcalendar-tz-1.3.3-4.jar;rs2xml.jar;sqlite-jdbc-3.36.0.3.jar;JTattoo-1.6.11.jar" -d classes src\Authentication.java src\Account.java src\Loading.java src\MyPage.java src\javaconnect.java
if errorlevel 1 (pause & exit /b)
jar uf BankingApp.jar -C classes .
echo Done. Now run run.bat
pause
