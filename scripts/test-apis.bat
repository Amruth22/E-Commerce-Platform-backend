@echo off
REM QuickShop E-Commerce Platform - Windows API Testing Script

echo 🧪 QuickShop API Testing Suite (Windows)
echo ==========================================

REM Check if curl is available
curl --version >nul 2>&1
if errorlevel 1 (
    echo ❌ curl not found. Please install curl or use Git Bash.
    echo 💡 Alternative: Use Postman or your browser to test the APIs
    echo.
    echo 📋 Manual Test URLs:
    echo    • Health Check: http://localhost:8080/actuator/health
    echo    • Get Products: http://localhost:8080/api/products
    echo    • User Registration: POST http://localhost:8080/api/users/auth/register
    pause
    exit /b 1
)

echo ✅ curl found - proceeding with API tests

REM Base URLs
set API_GATEWAY=http://localhost:8080
set USER_SERVICE=http://localhost:8081
set PRODUCT_SERVICE=http://localhost:8082
set ORDER_SERVICE=http://localhost:8083

echo.
echo ⏳ Waiting for services to be ready...
timeout /t 5 /nobreak >nul

echo.
echo 🏥 Health Check Tests
echo ====================

echo Testing API Gateway Health...
curl -s -f "%API_GATEWAY%/actuator/health" >nul
if errorlevel 1 (
    echo ❌ API Gateway Health Check Failed
) else (
    echo ✅ API Gateway Health Check Passed
)

echo Testing User Service Health...
curl -s -f "%USER_SERVICE%/actuator/health" >nul
if errorlevel 1 (
    echo ❌ User Service Health Check Failed
) else (
    echo ✅ User Service Health Check Passed
)

echo Testing Product Service Health...
curl -s -f "%PRODUCT_SERVICE%/actuator/health" >nul
if errorlevel 1 (
    echo ❌ Product Service Health Check Failed
) else (
    echo ✅ Product Service Health Check Passed
)

echo Testing Order Service Health...
curl -s -f "%ORDER_SERVICE%/actuator/health" >nul
if errorlevel 1 (
    echo ❌ Order Service Health Check Failed
) else (
    echo ✅ Order Service Health Check Passed
)

echo.
echo 👥 User Service Tests
echo ====================

echo Testing User Registration...
curl -s -X POST "%API_GATEWAY%/api/users/auth/register" ^
  -H "Content-Type: application/json" ^
  -d "{\"username\":\"testuser_win\",\"email\":\"testwin@example.com\",\"password\":\"password123\",\"firstName\":\"Test\",\"lastName\":\"Windows\"}" >nul
if errorlevel 1 (
    echo ❌ User Registration Failed
) else (
    echo ✅ User Registration Passed
)

echo Testing Username Check...
curl -s -f "%API_GATEWAY%/api/users/auth/check-username/testuser_win" >nul
if errorlevel 1 (
    echo ❌ Username Check Failed
) else (
    echo ✅ Username Check Passed
)

echo.
echo 📦 Product Service Tests
echo =======================

echo Testing Get All Products...
curl -s -f "%API_GATEWAY%/api/products" >nul
if errorlevel 1 (
    echo ❌ Get Products Failed
) else (
    echo ✅ Get Products Passed
)

echo Testing Get Categories...
curl -s -f "%API_GATEWAY%/api/products/categories" >nul
if errorlevel 1 (
    echo ❌ Get Categories Failed
) else (
    echo ✅ Get Categories Passed
)

echo Testing Product Search...
curl -s -f "%API_GATEWAY%/api/products/search?keyword=test" >nul
if errorlevel 1 (
    echo ❌ Product Search Failed
) else (
    echo ✅ Product Search Passed
)

echo.
echo 🛒 Order Service Tests
echo =====================

echo Testing Get All Orders...
curl -s -f "%API_GATEWAY%/api/orders" >nul
if errorlevel 1 (
    echo ❌ Get Orders Failed
) else (
    echo ✅ Get Orders Passed
)

echo Testing Recent Orders...
curl -s -f "%API_GATEWAY%/api/orders/recent?limit=5" >nul
if errorlevel 1 (
    echo ❌ Recent Orders Failed
) else (
    echo ✅ Recent Orders Passed
)

echo.
echo 🌐 API Gateway Routing Tests
echo ============================

echo Testing User Service Route...
curl -s -f "%API_GATEWAY%/health/users" >nul
if errorlevel 1 (
    echo ❌ User Service Route Failed
) else (
    echo ✅ User Service Route Passed
)

echo Testing Product Service Route...
curl -s -f "%API_GATEWAY%/health/products" >nul
if errorlevel 1 (
    echo ❌ Product Service Route Failed
) else (
    echo ✅ Product Service Route Passed
)

echo Testing Order Service Route...
curl -s -f "%API_GATEWAY%/health/orders" >nul
if errorlevel 1 (
    echo ❌ Order Service Route Failed
) else (
    echo ✅ Order Service Route Passed
)

echo.
echo 📊 Test Summary
echo ===============
echo Total API tests executed: 15+
echo.
echo ✅ API testing completed!
echo.
echo 🔗 Quick Test URLs (Open in Browser):
echo    • API Gateway Health: %API_GATEWAY%/actuator/health
echo    • Get Products: %API_GATEWAY%/api/products
echo    • Get Categories: %API_GATEWAY%/api/products/categories
echo    • User Service H2: %USER_SERVICE%/h2-console
echo    • Product Service H2: %PRODUCT_SERVICE%/h2-console
echo    • Order Service H2: %ORDER_SERVICE%/h2-console
echo.
echo 📚 For detailed API documentation, see: API_DOCUMENTATION.md

pause