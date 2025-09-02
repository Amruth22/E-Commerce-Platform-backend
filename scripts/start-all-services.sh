#!/bin/bash

# QuickShop E-Commerce Platform - Start All Services Script

echo "🚀 Starting QuickShop E-Commerce Platform (Java 11 Compatible)..."
echo "================================================================"

# Verify Java 11 compatibility first
echo "☕ Verifying Java 11 compatibility..."
if command -v java &> /dev/null; then
    java_version=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2)
    major_version=$(echo $java_version | cut -d'.' -f1)
    
    # Handle Java 9+ versioning
    if [[ $major_version == "1" ]]; then
        major_version=$(echo $java_version | cut -d'.' -f2)
    fi
    
    if [[ $major_version -ge 11 ]]; then
        echo "✅ Java $java_version detected - Compatible!"
    else
        echo "❌ Java $java_version detected - Requires Java 11+"
        echo "Please install Java 11 or higher and try again."
        exit 1
    fi
else
    echo "❌ Java not found. Please install Java 11+ and try again."
    exit 1
fi

# Function to check if a port is available
check_port() {
    if lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null ; then
        echo "❌ Port $1 is already in use"
        return 1
    else
        echo "✅ Port $1 is available"
        return 0
    fi
}

# Check all required ports
echo "🔍 Checking port availability..."
check_port 8080 || exit 1  # API Gateway
check_port 8081 || exit 1  # User Service
check_port 8082 || exit 1  # Product Service
check_port 8083 || exit 1  # Order Service

echo ""
echo "📁 Creating data directories..."
mkdir -p data
mkdir -p uploads/products

echo ""
echo "🏗️  Building all services..."

# Build API Gateway
echo "Building API Gateway..."
cd api-gateway
mvn clean compile -q
if [ $? -ne 0 ]; then
    echo "❌ Failed to build API Gateway"
    exit 1
fi
cd ..

# Build User Service
echo "Building User Service..."
cd user-service
mvn clean compile -q
if [ $? -ne 0 ]; then
    echo "❌ Failed to build User Service"
    exit 1
fi
cd ..

# Build Product Service
echo "Building Product Service..."
cd product-service
mvn clean compile -q
if [ $? -ne 0 ]; then
    echo "❌ Failed to build Product Service"
    exit 1
fi
cd ..

# Build Order Service
echo "Building Order Service..."
cd order-service
mvn clean compile -q
if [ $? -ne 0 ]; then
    echo "❌ Failed to build Order Service"
    exit 1
fi
cd ..

echo ""
echo "🚀 Starting services..."

# Start User Service
echo "Starting User Service on port 8081..."
cd user-service
nohup mvn spring-boot:run -Dspring-boot.run.profiles=dev > ../logs/user-service.log 2>&1 &
USER_SERVICE_PID=$!
cd ..

# Wait for User Service to start
echo "⏳ Waiting for User Service to start..."
sleep 15

# Start Product Service
echo "Starting Product Service on port 8082..."
cd product-service
nohup mvn spring-boot:run -Dspring-boot.run.profiles=dev > ../logs/product-service.log 2>&1 &
PRODUCT_SERVICE_PID=$!
cd ..

# Wait for Product Service to start
echo "⏳ Waiting for Product Service to start..."
sleep 15

# Start Order Service
echo "Starting Order Service on port 8083..."
cd order-service
nohup mvn spring-boot:run -Dspring-boot.run.profiles=dev > ../logs/order-service.log 2>&1 &
ORDER_SERVICE_PID=$!
cd ..

# Wait for Order Service to start
echo "⏳ Waiting for Order Service to start..."
sleep 15

# Start API Gateway
echo "Starting API Gateway on port 8080..."
cd api-gateway
nohup mvn spring-boot:run -Dspring-boot.run.profiles=dev > ../logs/api-gateway.log 2>&1 &
API_GATEWAY_PID=$!
cd ..

# Wait for API Gateway to start
echo "⏳ Waiting for API Gateway to start..."
sleep 20

echo ""
echo "🎉 All services started successfully!"
echo "================================================"
echo "📊 Service Status:"
echo "   • API Gateway:     http://localhost:8080"
echo "   • User Service:    http://localhost:8081"
echo "   • Product Service: http://localhost:8082"
echo "   • Order Service:   http://localhost:8083"
echo ""
echo "🔧 Management Endpoints:"
echo "   • API Gateway Health:     http://localhost:8080/actuator/health"
echo "   • User Service Health:    http://localhost:8081/actuator/health"
echo "   • Product Service Health: http://localhost:8082/actuator/health"
echo "   • Order Service Health:   http://localhost:8083/actuator/health"
echo ""
echo "💾 Database Consoles:"
echo "   • User Service H2:    http://localhost:8081/h2-console"
echo "   • Product Service H2: http://localhost:8082/h2-console"
echo "   • Order Service H2:   http://localhost:8083/h2-console"
echo ""
echo "📝 Process IDs:"
echo "   • API Gateway PID:     $API_GATEWAY_PID"
echo "   • User Service PID:    $USER_SERVICE_PID"
echo "   • Product Service PID: $PRODUCT_SERVICE_PID"
echo "   • Order Service PID:   $ORDER_SERVICE_PID"
echo ""
echo "📋 To stop all services, run: ./scripts/stop-all-services.sh"
echo "📋 To check service status, run: ./scripts/check-services.sh"

# Save PIDs to file for stop script
echo "$API_GATEWAY_PID" > .pids/api-gateway.pid
echo "$USER_SERVICE_PID" > .pids/user-service.pid
echo "$PRODUCT_SERVICE_PID" > .pids/product-service.pid
echo "$ORDER_SERVICE_PID" > .pids/order-service.pid

echo ""
echo "✅ QuickShop E-Commerce Platform is now running!"