@echo off
REM QuickShop E-Commerce Platform - Windows Sample Data Script

echo 📊 Initializing QuickShop with Sample Data (Windows)...
echo ======================================================

REM Check if curl is available
curl --version >nul 2>&1
if errorlevel 1 (
    echo ❌ curl not found. Please install curl or use Git Bash.
    echo 💡 You can manually test the APIs using Postman or browser
    pause
    exit /b 1
)

REM Base URLs
set API_GATEWAY=http://localhost:8080
set USER_SERVICE=http://localhost:8081
set PRODUCT_SERVICE=http://localhost:8082
set ORDER_SERVICE=http://localhost:8083

echo ⏳ Waiting for services to be ready...
timeout /t 10 /nobreak >nul

echo.
echo 👥 Creating Sample Users...
echo ============================

echo Creating admin user...
curl -s -X POST "%USER_SERVICE%/auth/register" ^
  -H "Content-Type: application/json" ^
  -d "{\"username\":\"admin\",\"email\":\"admin@quickshop.com\",\"password\":\"admin123\",\"firstName\":\"Admin\",\"lastName\":\"User\",\"phoneNumber\":\"+1-555-0001\",\"address\":\"123 Admin Street\",\"city\":\"Admin City\",\"country\":\"USA\",\"postalCode\":\"12345\"}"

echo.
echo Creating customer users...

curl -s -X POST "%USER_SERVICE%/auth/register" ^
  -H "Content-Type: application/json" ^
  -d "{\"username\":\"john_doe\",\"email\":\"john.doe@email.com\",\"password\":\"password123\",\"firstName\":\"John\",\"lastName\":\"Doe\",\"phoneNumber\":\"+1-555-0101\",\"address\":\"456 Oak Avenue\",\"city\":\"Springfield\",\"country\":\"USA\",\"postalCode\":\"62701\"}"

curl -s -X POST "%USER_SERVICE%/auth/register" ^
  -H "Content-Type: application/json" ^
  -d "{\"username\":\"jane_smith\",\"email\":\"jane.smith@email.com\",\"password\":\"password123\",\"firstName\":\"Jane\",\"lastName\":\"Smith\",\"phoneNumber\":\"+1-555-0102\",\"address\":\"789 Pine Street\",\"city\":\"Madison\",\"country\":\"USA\",\"postalCode\":\"53703\"}"

echo.
echo 📱 Creating Sample Products...
echo ==============================

REM Electronics
echo Creating iPhone 15 Pro...
curl -s -X POST "%PRODUCT_SERVICE%/products" ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"iPhone 15 Pro\",\"description\":\"Latest iPhone with advanced camera system and A17 Pro chip\",\"price\":999.99,\"category\":\"Electronics\",\"brand\":\"Apple\",\"stockQuantity\":50,\"weight\":0.221,\"dimensions\":\"159.9 x 76.7 x 8.25 mm\",\"color\":\"Space Black\",\"warrantyPeriod\":\"1 Year\",\"rating\":4.8,\"reviewCount\":1250,\"tags\":[\"smartphone\",\"apple\",\"5g\",\"camera\"]}"

echo Creating Samsung Galaxy S24 Ultra...
curl -s -X POST "%PRODUCT_SERVICE%/products" ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"Samsung Galaxy S24 Ultra\",\"description\":\"Premium Android smartphone with S Pen and advanced AI features\",\"price\":1199.99,\"category\":\"Electronics\",\"brand\":\"Samsung\",\"stockQuantity\":30,\"weight\":0.232,\"dimensions\":\"162.3 x 79.0 x 8.6 mm\",\"color\":\"Titanium Gray\",\"warrantyPeriod\":\"1 Year\",\"rating\":4.7,\"reviewCount\":890,\"tags\":[\"smartphone\",\"samsung\",\"android\",\"s-pen\"]}"

echo Creating MacBook Pro 14-inch...
curl -s -X POST "%PRODUCT_SERVICE%/products" ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"MacBook Pro 14-inch\",\"description\":\"Powerful laptop with M3 chip for professional workflows\",\"price\":1999.99,\"category\":\"Electronics\",\"brand\":\"Apple\",\"stockQuantity\":25,\"weight\":1.6,\"dimensions\":\"312.6 x 221.2 x 15.5 mm\",\"color\":\"Space Gray\",\"warrantyPeriod\":\"1 Year\",\"rating\":4.9,\"reviewCount\":567,\"tags\":[\"laptop\",\"apple\",\"m3\",\"professional\"]}"

REM Clothing
echo Creating Nike Air Max 270...
curl -s -X POST "%PRODUCT_SERVICE%/products" ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"Nike Air Max 270\",\"description\":\"Comfortable running shoes with Max Air cushioning\",\"price\":150.00,\"category\":\"Clothing\",\"brand\":\"Nike\",\"stockQuantity\":100,\"size\":\"US 10\",\"color\":\"Black/White\",\"material\":\"Synthetic/Mesh\",\"rating\":4.5,\"reviewCount\":2340,\"tags\":[\"shoes\",\"running\",\"nike\",\"air-max\"]}"

echo Creating Levi's 501 Original Jeans...
curl -s -X POST "%PRODUCT_SERVICE%/products" ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"Levi's 501 Original Jeans\",\"description\":\"Classic straight-leg jeans with authentic fit and feel\",\"price\":89.99,\"category\":\"Clothing\",\"brand\":\"Levi's\",\"stockQuantity\":75,\"size\":\"32x32\",\"color\":\"Dark Blue\",\"material\":\"100%% Cotton\",\"rating\":4.6,\"reviewCount\":1890,\"tags\":[\"jeans\",\"denim\",\"levis\",\"classic\"]}"

REM Home & Garden
echo Creating Dyson V15 Detect...
curl -s -X POST "%PRODUCT_SERVICE%/products" ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"Dyson V15 Detect\",\"description\":\"Powerful cordless vacuum with laser dust detection\",\"price\":749.99,\"category\":\"Home & Garden\",\"brand\":\"Dyson\",\"stockQuantity\":40,\"weight\":3.1,\"color\":\"Yellow/Nickel\",\"warrantyPeriod\":\"2 Years\",\"rating\":4.7,\"reviewCount\":1120,\"tags\":[\"vacuum\",\"cordless\",\"dyson\",\"cleaning\"]}"

echo Creating Instant Pot Duo 7-in-1...
curl -s -X POST "%PRODUCT_SERVICE%/products" ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"Instant Pot Duo 7-in-1\",\"description\":\"Multi-functional electric pressure cooker for quick meals\",\"price\":99.99,\"category\":\"Home & Garden\",\"brand\":\"Instant Pot\",\"stockQuantity\":60,\"weight\":5.8,\"dimensions\":\"325 x 318 x 295 mm\",\"color\":\"Stainless Steel\",\"warrantyPeriod\":\"1 Year\",\"rating\":4.8,\"reviewCount\":3450,\"tags\":[\"kitchen\",\"pressure-cooker\",\"instant-pot\",\"cooking\"]}"

REM Books
echo Creating The Psychology of Money...
curl -s -X POST "%PRODUCT_SERVICE%/products" ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"The Psychology of Money\",\"description\":\"Timeless lessons on wealth, greed, and happiness by Morgan Housel\",\"price\":16.99,\"category\":\"Books\",\"brand\":\"Harriman House\",\"stockQuantity\":200,\"weight\":0.3,\"dimensions\":\"198 x 129 x 20 mm\",\"rating\":4.9,\"reviewCount\":5670,\"tags\":[\"finance\",\"psychology\",\"money\",\"bestseller\"]}"

echo.
echo ✅ Sample data initialization completed!
echo ========================================
echo.
echo 📊 Summary:
echo    • 3 Users created (admin, john_doe, jane_smith)
echo    • 8 Products created across 4 categories
echo    • All services are ready for testing
echo.
echo 🔗 Quick Links:
echo    • API Gateway: http://localhost:8080
echo    • User Service: http://localhost:8081
echo    • Product Service: http://localhost:8082
echo    • Order Service: http://localhost:8083
echo.
echo 🧪 Test the APIs:
echo    • Get all products: %API_GATEWAY%/api/products
echo    • View in browser or run: scripts\test-apis.bat

pause