@echo off
REM QuickShop E-Commerce Platform - Windows Troubleshooting Script

echo 🔧 QuickShop Windows Troubleshooting
echo ====================================

echo.
echo 📋 System Information:
echo ======================
echo Computer: %COMPUTERNAME%
echo User: %USERNAME%
echo OS: %OS%
echo Processor: %PROCESSOR_ARCHITECTURE%

echo.
echo ☕ Java Configuration:
echo =====================
echo JAVA_HOME: %JAVA_HOME%

echo.
echo Java Version:
java -version 2>nul
if errorlevel 1 (
    echo ❌ Java not found in PATH
    echo 💡 Solution: Install Java 11+ and add to PATH
    echo    Download from: https://adoptium.net/
) else (
    echo ✅ Java found
)

echo.
echo Maven Version:
mvn -version 2>nul
if errorlevel 1 (
    echo ❌ Maven not found in PATH
    echo 💡 Solution: Install Maven 3.6+ and add to PATH
    echo    Download from: https://maven.apache.org/download.cgi
) else (
    echo ✅ Maven found
)

echo.
echo 🔌 Port Status Check:
echo =====================

for %%p in (8080 8081 8082 8083) do (
    echo Checking port %%p...
    netstat -an | find "LISTENING" | find ":%%p" >nul
    if errorlevel 1 (
        echo ✅ Port %%p is available
    ) else (
        echo ❌ Port %%p is in use
        echo    Process using port %%p:
        for /f "tokens=5" %%a in ('netstat -ano ^| find ":%%p"') do (
            tasklist /fi "pid eq %%a" 2>nul | find /v "INFO:"
        )
    )
)

echo.
echo 📁 Project Structure Check:
echo ===========================

if exist "user-service\pom.xml" (
    echo ✅ user-service\pom.xml found
) else (
    echo ❌ user-service\pom.xml missing
)

if exist "product-service\pom.xml" (
    echo ✅ product-service\pom.xml found
) else (
    echo ❌ product-service\pom.xml missing
)

if exist "order-service\pom.xml" (
    echo ✅ order-service\pom.xml found
) else (
    echo ❌ order-service\pom.xml missing
)

if exist "api-gateway\pom.xml" (
    echo ✅ api-gateway\pom.xml found
) else (
    echo ❌ api-gateway\pom.xml missing
)

echo.
echo 🏗️ Compilation Test:
echo ====================

echo Testing User Service compilation...
cd user-service 2>nul
if errorlevel 1 (
    echo ❌ Cannot access user-service directory
    cd ..
    goto :product_test
)

mvn clean compile -q >nul 2>&1
if errorlevel 1 (
    echo ❌ User Service compilation failed
    echo 💡 Try: cd user-service && mvn clean compile
) else (
    echo ✅ User Service compiles successfully
)
cd ..

:product_test
echo Testing Product Service compilation...
cd product-service 2>nul
if errorlevel 1 (
    echo ❌ Cannot access product-service directory
    cd ..
    goto :order_test
)

mvn clean compile -q >nul 2>&1
if errorlevel 1 (
    echo ❌ Product Service compilation failed
    echo 💡 Try: cd product-service && mvn clean compile
) else (
    echo ✅ Product Service compiles successfully
)
cd ..

:order_test
echo Testing Order Service compilation...
cd order-service 2>nul
if errorlevel 1 (
    echo ❌ Cannot access order-service directory
    cd ..
    goto :gateway_test
)

mvn clean compile -q >nul 2>&1
if errorlevel 1 (
    echo ❌ Order Service compilation failed
    echo 💡 Try: cd order-service && mvn clean compile
) else (
    echo ✅ Order Service compiles successfully
)
cd ..

:gateway_test
echo Testing API Gateway compilation...
cd api-gateway 2>nul
if errorlevel 1 (
    echo ❌ Cannot access api-gateway directory
    cd ..
    goto :recommendations
)

mvn clean compile -q >nul 2>&1
if errorlevel 1 (
    echo ❌ API Gateway compilation failed
    echo 💡 Try: cd api-gateway && mvn clean compile
) else (
    echo ✅ API Gateway compiles successfully
)
cd ..

:recommendations
echo.
echo 💡 Common Solutions:
echo ===================

echo 1. Java Issues:
echo    • Ensure Java 11+ is installed
echo    • Add JAVA_HOME environment variable
echo    • Add %%JAVA_HOME%%\bin to PATH

echo.
echo 2. Maven Issues:
echo    • Download Maven from https://maven.apache.org/
echo    • Extract to C:\Program Files\Apache\maven
echo    • Add C:\Program Files\Apache\maven\bin to PATH

echo.
echo 3. Port Issues:
echo    • Close applications using ports 8080-8083
echo    • Use Task Manager to end Java processes
echo    • Restart Command Prompt as Administrator

echo.
echo 4. Compilation Issues:
echo    • Run: mvn clean install in each service directory
echo    • Check internet connection for Maven dependencies
echo    • Clear Maven cache: del /s %%USERPROFILE%%\.m2\repository

echo.
echo 5. Windows-Specific:
echo    • Run Command Prompt as Administrator
echo    • Disable Windows Defender temporarily
echo    • Check Windows Firewall settings

echo.
echo 🔗 Correct Commands for Windows:
echo ================================

echo Manual Start Commands:
echo cd user-service
echo mvn spring-boot:run "-Dspring-boot.run.profiles=dev"

echo.
echo Automated Start:
echo scripts\start-all-services.bat

echo.
echo ✅ Troubleshooting completed!
echo If issues persist, check the documentation:
echo • WINDOWS_SETUP.md
echo • README.md

pause