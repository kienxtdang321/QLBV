@echo off
echo ========================================
echo Hospital Management System - Startup
echo ========================================
echo.

REM Set Java and Maven paths
set "JAVA_HOME=C:\Program Files\Java\jdk-21"
set "PATH=%JAVA_HOME%\bin;%PATH%;C:\Program Files (x86)\Apache\maven\apache-maven-3.9.12\bin"

echo Checking Maven installation...
mvn -version
if errorlevel 1 (
    echo ERROR: Maven not found!
    echo Please check Maven installation path.
    pause
    exit /b 1
)

echo.
echo Starting MySQL check...
net start | findstr /i "mysql" >nul
if errorlevel 1 (
    echo WARNING: MySQL service may not be running!
    echo Please start MySQL service before continuing.
    echo.
)

echo.
echo Building and running the application...
echo This may take a few minutes on first run...
echo.

REM Build and run
mvn clean install
if errorlevel 1 (
    echo.
    echo ERROR: Build failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo Starting Spring Boot Application...
echo ========================================
echo.
echo Application will be available at: http://localhost:8081
echo Press Ctrl+C to stop the application
echo.

mvn spring-boot:run

pause
