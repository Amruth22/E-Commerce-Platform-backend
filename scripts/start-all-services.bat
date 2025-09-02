@echo off
REM QuickShop E-Commerce Platform - Windows Start Script

echo 🚀 Starting QuickShop E-Commerce Platform (Java 11 Compatible - Windows)...
echo ========================================================================

REM Verify Java 11 compatibility first
echo ☕ Verifying Java 11 compatibility...
java -version 2>nul
if errorlevel 1 (
    echo ❌ Java not found. Please install Java 11+ and add it to PATH.
    pause
    exit /b 1
)

REM Get Java version
for /f "tokens=3" %%g in ('java -version 2^>^&1 ^| findstr /i "version"') do (
    set JAVA_VERSION=%%g
)
set JAVA_VERSION=%JAVA_VERSION:"=%
echo ✅ Java %JAVA_VERSION% detected

REM Check Maven
mvn -version >nul 2>&1
if errorlevel 1 (
    echo ❌ Maven not found. Please install Maven 3.6+ and add it to PATH.
    pause
    exit /b 1
)

echo ✅ Maven found

REM Function to check if a port is available
echo 🔍 Checking port availability...
netstat -an | find "LISTENING" | find ":8080" >nul
if not errorlevel 1 (
    echo ❌ Port 8080 is already in use
    pause
    exit /b 1
)
echo ✅ Port 8080 is available

netstat -an | find "LISTENING" | find ":8081" >nul
if not errorlevel 1 (
    echo ❌ Port 8081 is already in use
    pause
    exit /b 1
)
echo ✅ Port 8081 is available

netstat -an | find "LISTENING" | find ":8082" >nul
if not errorlevel 1 (
    echo ❌ Port 8082 is already in use
    pause
    exit /b 1
)
echo ✅ Port 8082 is available

netstat -an | find "LISTENING" | find ":8083" >nul
if not errorlevel 1 (
    echo ❌ Port 8083 is already in use
    pause
    exit /b 1
)
echo ✅ Port 8083 is available

echo.
echo 📁 Creating data directories...
if not exist "data" mkdir data
if not exist "logs" mkdir logs
if not exist "uploads\products" mkdir uploads\products

echo.
echo 🏗️ Building all services...

REM Build User Service
echo Building User Service...
cd user-service
call mvn clean compile -q
if errorlevel 1 (
    echo ❌ Failed to build User Service
    cd ..
    pause
    exit /b 1
)
cd ..

REM Build Product Service
echo Building Product Service...
cd product-service
call mvn clean compile -q
if errorlevel 1 (
    echo ❌ Failed to build Product Service
    cd ..
    pause
    exit /b 1
)
cd ..

REM Build Order Service
echo Building Order Service...
cd order-service
call mvn clean compile -q
if errorlevel 1 (
    echo ❌ Failed to build Order Service
    cd ..
    pause
    exit /b 1
)
cd ..

REM Build API Gateway
echo Building API Gateway...
cd api-gateway
call mvn clean compile -q
if errorlevel 1 (
    echo ❌ Failed to build API Gateway
    cd ..
    pause
    exit /b 1
)
cd ..

echo.
echo 🚀 Starting services...
echo ⚠️  This will open 4 new command windows for each service.
echo    Please wait for all services to start before testing.

REM Start User Service
echo Starting User Service on port 8081...
start "User Service" cmd /k "cd user-service && mvn spring-boot:run "-Dspring-boot.run.profiles=dev""

REM Wait a bit
timeout /t 15 /nobreak >nul

REM Start Product Service
echo Starting Product Service on port 8082...
start "Product Service" cmd /k "cd product-service && mvn spring-boot:run "-Dspring-boot.run.profiles=dev""

REM Wait a bit
timeout /t 15 /nobreak >nul

REM Start Order Service
echo Starting Order Service on port 8083...
start "Order Service" cmd /k "cd order-service && mvn spring-boot:run "-Dspring-boot.run.profiles=dev""

REM Wait a bit
timeout /t 15 /nobreak >nul

REM Start API Gateway
echo Starting API Gateway on port 8080...
start "API Gateway" cmd /k "cd api-gateway && mvn spring-boot:run "-Dspring-boot.run.profiles=dev""

echo.
echo 🎉 All services are starting!
echo ================================================
echo 📊 Service Status:
echo    • API Gateway:     http://localhost:8080
echo    • User Service:    http://localhost:8081
echo    • Product Service: http://localhost:8082
echo    • Order Service:   http://localhost:8083
echo.
echo 🔧 Management Endpoints:
echo    • API Gateway Health:     http://localhost:8080/actuator/health
echo    • User Service Health:    http://localhost:8081/actuator/health
echo    • Product Service Health: http://localhost:8082/actuator/health
echo    • Order Service Health:   http://localhost:8083/actuator/health
echo.
echo 💾 Database Consoles:
echo    • User Service H2:    http://localhost:8081/h2-console
echo    • Product Service H2: http://localhost:8082/h2-console
echo    • Order Service H2:   http://localhost:8083/h2-console
echo.
echo ⏳ Please wait 2-3 minutes for all services to fully start.
echo 📋 To test the services, run: scripts\test-apis.bat
echo 📋 To stop services, close all the opened command windows.
echo.
echo ✅ QuickShop E-Commerce Platform is starting on Windows!

pause