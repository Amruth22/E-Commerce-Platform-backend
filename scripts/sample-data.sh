#!/bin/bash

# QuickShop E-Commerce Platform - Sample Data Initialization Script

echo "📊 Initializing QuickShop with Sample Data..."
echo "=============================================="

# Base URLs
API_GATEWAY="http://localhost:8080"
USER_SERVICE="http://localhost:8081"
PRODUCT_SERVICE="http://localhost:8082"
ORDER_SERVICE="http://localhost:8083"

# Function to wait for service to be ready
wait_for_service() {
    local service_name=$1
    local url=$2
    local max_attempts=30
    local attempt=1
    
    echo "⏳ Waiting for $service_name to be ready..."
    
    while [ $attempt -le $max_attempts ]; do
        if curl -s -f "$url/actuator/health" > /dev/null 2>&1; then
            echo "✅ $service_name is ready!"
            return 0
        fi
        
        echo "   Attempt $attempt/$max_attempts - waiting..."
        sleep 2
        attempt=$((attempt + 1))
    done
    
    echo "❌ $service_name failed to start within expected time"
    return 1
}

# Wait for all services to be ready
wait_for_service "User Service" $USER_SERVICE || exit 1
wait_for_service "Product Service" $PRODUCT_SERVICE || exit 1
wait_for_service "Order Service" $ORDER_SERVICE || exit 1

echo ""
echo "👥 Creating Sample Users..."
echo "============================"

# Create Admin User
echo "Creating admin user..."
curl -s -X POST "$USER_SERVICE/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "username": "admin",
    "email": "admin@quickshop.com",
    "password": "admin123",
    "firstName": "Admin",
    "lastName": "User",
    "phoneNumber": "+1-555-0001",
    "address": "123 Admin Street",
    "city": "Admin City",
    "country": "USA",
    "postalCode": "12345"
  }' | jq '.'

# Create Sample Customers
echo ""
echo "Creating customer users..."

curl -s -X POST "$USER_SERVICE/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "email": "john.doe@email.com",
    "password": "password123",
    "firstName": "John",
    "lastName": "Doe",
    "phoneNumber": "+1-555-0101",
    "address": "456 Oak Avenue",
    "city": "Springfield",
    "country": "USA",
    "postalCode": "62701"
  }' | jq '.'

curl -s -X POST "$USER_SERVICE/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "username": "jane_smith",
    "email": "jane.smith@email.com",
    "password": "password123",
    "firstName": "Jane",
    "lastName": "Smith",
    "phoneNumber": "+1-555-0102",
    "address": "789 Pine Street",
    "city": "Madison",
    "country": "USA",
    "postalCode": "53703"
  }' | jq '.'

echo ""
echo "📱 Creating Sample Products..."
echo "=============================="

# Electronics
curl -s -X POST "$PRODUCT_SERVICE/products" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "iPhone 15 Pro",
    "description": "Latest iPhone with advanced camera system and A17 Pro chip",
    "price": 999.99,
    "category": "Electronics",
    "brand": "Apple",
    "stockQuantity": 50,
    "weight": 0.221,
    "dimensions": "159.9 x 76.7 x 8.25 mm",
    "color": "Space Black",
    "warrantyPeriod": "1 Year",
    "rating": 4.8,
    "reviewCount": 1250,
    "tags": ["smartphone", "apple", "5g", "camera"]
  }' | jq '.'

curl -s -X POST "$PRODUCT_SERVICE/products" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Samsung Galaxy S24 Ultra",
    "description": "Premium Android smartphone with S Pen and advanced AI features",
    "price": 1199.99,
    "category": "Electronics",
    "brand": "Samsung",
    "stockQuantity": 30,
    "weight": 0.232,
    "dimensions": "162.3 x 79.0 x 8.6 mm",
    "color": "Titanium Gray",
    "warrantyPeriod": "1 Year",
    "rating": 4.7,
    "reviewCount": 890,
    "tags": ["smartphone", "samsung", "android", "s-pen"]
  }' | jq '.'

curl -s -X POST "$PRODUCT_SERVICE/products" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "MacBook Pro 14-inch",
    "description": "Powerful laptop with M3 chip for professional workflows",
    "price": 1999.99,
    "category": "Electronics",
    "brand": "Apple",
    "stockQuantity": 25,
    "weight": 1.6,
    "dimensions": "312.6 x 221.2 x 15.5 mm",
    "color": "Space Gray",
    "warrantyPeriod": "1 Year",
    "rating": 4.9,
    "reviewCount": 567,
    "tags": ["laptop", "apple", "m3", "professional"]
  }' | jq '.'

# Clothing
curl -s -X POST "$PRODUCT_SERVICE/products" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Nike Air Max 270",
    "description": "Comfortable running shoes with Max Air cushioning",
    "price": 150.00,
    "category": "Clothing",
    "brand": "Nike",
    "stockQuantity": 100,
    "size": "US 10",
    "color": "Black/White",
    "material": "Synthetic/Mesh",
    "rating": 4.5,
    "reviewCount": 2340,
    "tags": ["shoes", "running", "nike", "air-max"]
  }' | jq '.'

curl -s -X POST "$PRODUCT_SERVICE/products" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Levi'\''s 501 Original Jeans",
    "description": "Classic straight-leg jeans with authentic fit and feel",
    "price": 89.99,
    "category": "Clothing",
    "brand": "Levi'\''s",
    "stockQuantity": 75,
    "size": "32x32",
    "color": "Dark Blue",
    "material": "100% Cotton",
    "rating": 4.6,
    "reviewCount": 1890,
    "tags": ["jeans", "denim", "levis", "classic"]
  }' | jq '.'

# Home & Garden
curl -s -X POST "$PRODUCT_SERVICE/products" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Dyson V15 Detect",
    "description": "Powerful cordless vacuum with laser dust detection",
    "price": 749.99,
    "category": "Home & Garden",
    "brand": "Dyson",
    "stockQuantity": 40,
    "weight": 3.1,
    "color": "Yellow/Nickel",
    "warrantyPeriod": "2 Years",
    "rating": 4.7,
    "reviewCount": 1120,
    "tags": ["vacuum", "cordless", "dyson", "cleaning"]
  }' | jq '.'

curl -s -X POST "$PRODUCT_SERVICE/products" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Instant Pot Duo 7-in-1",
    "description": "Multi-functional electric pressure cooker for quick meals",
    "price": 99.99,
    "category": "Home & Garden",
    "brand": "Instant Pot",
    "stockQuantity": 60,
    "weight": 5.8,
    "dimensions": "325 x 318 x 295 mm",
    "color": "Stainless Steel",
    "warrantyPeriod": "1 Year",
    "rating": 4.8,
    "reviewCount": 3450,
    "tags": ["kitchen", "pressure-cooker", "instant-pot", "cooking"]
  }' | jq '.'

# Books
curl -s -X POST "$PRODUCT_SERVICE/products" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "The Psychology of Money",
    "description": "Timeless lessons on wealth, greed, and happiness by Morgan Housel",
    "price": 16.99,
    "category": "Books",
    "brand": "Harriman House",
    "stockQuantity": 200,
    "weight": 0.3,
    "dimensions": "198 x 129 x 20 mm",
    "rating": 4.9,
    "reviewCount": 5670,
    "tags": ["finance", "psychology", "money", "bestseller"]
  }' | jq '.'

echo ""
echo "✅ Sample data initialization completed!"
echo "========================================"
echo ""
echo "📊 Summary:"
echo "   • 3 Users created (admin, john_doe, jane_smith)"
echo "   • 8 Products created across 4 categories"
echo "   • All services are ready for testing"
echo ""
echo "🔗 Quick Links:"
echo "   • API Gateway: http://localhost:8080"
echo "   • User Service: http://localhost:8081"
echo "   • Product Service: http://localhost:8082"
echo "   • Order Service: http://localhost:8083"
echo ""
echo "🧪 Test the APIs:"
echo "   • Get all products: curl http://localhost:8080/api/products"
echo "   • Login as admin: curl -X POST http://localhost:8080/api/users/auth/login -H \"Content-Type: application/json\" -d '{\"usernameOrEmail\":\"admin\",\"password\":\"admin123\"}'"