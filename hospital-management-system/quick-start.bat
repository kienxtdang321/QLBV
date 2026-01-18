@echo off
echo ========================================
echo Hospital Management System - Quick Start
echo ========================================
echo.

REM Set Java and Maven paths
set "JAVA_HOME=C:\Program Files\Java\jdk-21"
set "PATH=%JAVA_HOME%\bin;%PATH%;C:\Program Files (x86)\Apache\maven\apache-maven-3.9.12\bin"

echo Starting application (skipping tests for faster startup)...
echo Application will be available at: http://localhost:8081
echo.
echo Default Admin Login:
echo   Username: admin
echo   Password: admin123
echo.
echo Press Ctrl+C to stop the application
echo.

mvn spring-boot:run -DskipTests

pause
