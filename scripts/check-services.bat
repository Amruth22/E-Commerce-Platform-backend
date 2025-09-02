@echo off
REM QuickShop E-Commerce Platform - Windows Service Health Check Script

echo 🔍 QuickShop Service Health Check (Windows)
echo =============================================

REM Check if curl is available
curl --version >nul 2>&1
if errorlevel 1 (
    echo ❌ curl not found. Using basic port checks instead.
    echo 💡 Install curl for detailed health checks.
    goto :port_check
)

REM Base URLs
set API_GATEWAY=http://localhost:8080
set USER_SERVICE=http://localhost:8081
set PRODUCT_SERVICE=http://localhost:8082
set ORDER_SERVICE=http://localhost:8083

echo.
echo 🏥 Health Status:
echo ==================

echo Testing API Gateway (port 8080)...
curl -s -f "%API_GATEWAY%/actuator/health" >nul
if errorlevel 1 (
    echo ❌ API Gateway - NOT HEALTHY
) else (
    echo ✅ API Gateway - HEALTHY
)

echo Testing User Service (port 8081)...
curl -s -f "%USER_SERVICE%/actuator/health" >nul
if errorlevel 1 (
    echo ❌ User Service - NOT HEALTHY
) else (
    echo ✅ User Service - HEALTHY
)

echo Testing Product Service (port 8082)...
curl -s -f "%PRODUCT_SERVICE%/actuator/health" >nul
if errorlevel 1 (
    echo ❌ Product Service - NOT HEALTHY
) else (
    echo ✅ Product Service - HEALTHY
)

echo Testing Order Service (port 8083)...
curl -s -f "%ORDER_SERVICE%/actuator/health" >nul
if errorlevel 1 (
    echo ❌ Order Service - NOT HEALTHY
) else (
    echo ✅ Order Service - HEALTHY
)

echo.
echo 🌐 API Endpoints Test:
echo ======================

echo Testing API Gateway routing...
curl -s -f "%API_GATEWAY%/health/users" >nul
if errorlevel 1 (
    echo ❌ User Service route failed
) else (
    echo ✅ User Service route working
)

curl -s -f "%API_GATEWAY%/health/products" >nul
if errorlevel 1 (
    echo ❌ Product Service route failed
) else (
    echo ✅ Product Service route working
)

curl -s -f "%API_GATEWAY%/health/orders" >nul
if errorlevel 1 (
    echo ❌ Order Service route failed
) else (
    echo ✅ Order Service route working
)

goto :database_check

:port_check
echo.
echo 🔌 Port Status Check:
echo =====================

netstat -an | find "LISTENING" | find ":8080" >nul
if errorlevel 1 (
    echo ❌ Port 8080 (API Gateway) - NOT LISTENING
) else (
    echo ✅ Port 8080 (API Gateway) - LISTENING
)

netstat -an | find "LISTENING" | find ":8081" >nul
if errorlevel 1 (
    echo ❌ Port 8081 (User Service) - NOT LISTENING
) else (
    echo ✅ Port 8081 (User Service) - LISTENING
)

netstat -an | find "LISTENING" | find ":8082" >nul
if errorlevel 1 (
    echo ❌ Port 8082 (Product Service) - NOT LISTENING
) else (
    echo ✅ Port 8082 (Product Service) - LISTENING
)

netstat -an | find "LISTENING" | find ":8083" >nul
if errorlevel 1 (
    echo ❌ Port 8083 (Order Service) - NOT LISTENING
) else (
    echo ✅ Port 8083 (Order Service) - LISTENING
)

:database_check
echo.
echo 💾 Database Status:
echo ===================

echo 🔍 H2 Console Access:
if exist "data" (
    echo ✅ Data directory exists
) else (
    echo ❌ Data directory not found
)

echo    • User Service H2:    http://localhost:8081/h2-console
echo    • Product Service H2: http://localhost:8082/h2-console
echo    • Order Service H2:   http://localhost:8083/h2-console

echo.
echo 📊 Process Information:
echo =======================

echo 🔍 Java processes:
wmic process where "name='java.exe'" get processid,commandline 2>nul | find "spring-boot" >nul
if errorlevel 1 (
    echo ❌ No Spring Boot processes found
) else (
    echo ✅ Spring Boot processes are running
    wmic process where "name='java.exe' and commandline like '%%spring-boot%%'" get processid,commandline 2>nul
)

echo.
echo 📁 Data Directories:
echo ====================

if exist "data" (
    echo ✅ data\ directory exists
    dir data 2>nul | find "File(s)" >nul
    if not errorlevel 1 (
        echo    📊 Contains database files
    )
) else (
    echo ❌ data\ directory not found
)

if exist "uploads\products" (
    echo ✅ uploads\products\ directory exists
) else (
    echo ❌ uploads\products\ directory not found
)

if exist "logs" (
    echo ✅ logs\ directory exists
    dir logs 2>nul | find "File(s)" >nul
    if not errorlevel 1 (
        echo    📊 Contains log files
    )
) else (
    echo ❌ logs\ directory not found
)

echo.
echo 🔗 Quick Access URLs:
echo =====================
echo    • API Gateway:        http://localhost:8080
echo    • User Service:       http://localhost:8081
echo    • Product Service:    http://localhost:8082
echo    • Order Service:      http://localhost:8083
echo    • Get Products:       http://localhost:8080/api/products
echo    • API Gateway Health: http://localhost:8080/actuator/health

echo.
echo ✅ Health check completed!

pause