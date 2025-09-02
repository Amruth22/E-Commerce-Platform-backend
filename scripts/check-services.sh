#!/bin/bash

# QuickShop E-Commerce Platform - Service Health Check Script

echo "🔍 QuickShop Service Health Check"
echo "=================================="

# Function to check service health
check_service() {
    local service_name=$1
    local port=$2
    local health_endpoint=$3
    
    echo -n "🔍 Checking $service_name (port $port)... "
    
    # Check if port is listening
    if ! lsof -Pi :$port -sTCP:LISTEN -t >/dev/null 2>&1; then
        echo "❌ NOT RUNNING (port not listening)"
        return 1
    fi
    
    # Check health endpoint
    if curl -s -f "$health_endpoint" > /dev/null 2>&1; then
        echo "✅ HEALTHY"
        return 0
    else
        echo "⚠️  RUNNING but health check failed"
        return 1
    fi
}

# Function to get service info
get_service_info() {
    local service_name=$1
    local port=$2
    local info_endpoint=$3
    
    if curl -s -f "$info_endpoint" > /dev/null 2>&1; then
        local response=$(curl -s "$info_endpoint")
        echo "   📊 Info: $response"
    fi
}

echo ""
echo "🏥 Health Status:"
echo "=================="

# Check all services
check_service "API Gateway" 8080 "http://localhost:8080/actuator/health"
check_service "User Service" 8081 "http://localhost:8081/actuator/health"
check_service "Product Service" 8082 "http://localhost:8082/actuator/health"
check_service "Order Service" 8083 "http://localhost:8083/actuator/health"

echo ""
echo "🌐 API Endpoints Test:"
echo "======================"

# Test API Gateway routing
echo -n "🔍 Testing API Gateway routing... "
if curl -s -f "http://localhost:8080/health/users" > /dev/null 2>&1; then
    echo "✅ User Service route working"
else
    echo "❌ User Service route failed"
fi

echo -n "🔍 Testing Product Service route... "
if curl -s -f "http://localhost:8080/health/products" > /dev/null 2>&1; then
    echo "✅ Product Service route working"
else
    echo "❌ Product Service route failed"
fi

echo -n "🔍 Testing Order Service route... "
if curl -s -f "http://localhost:8080/health/orders" > /dev/null 2>&1; then
    echo "✅ Order Service route working"
else
    echo "❌ Order Service route failed"
fi

echo ""
echo "💾 Database Status:"
echo "==================="

# Check H2 consoles
for service in "User" "Product" "Order"; do
    local port=""
    case $service in
        "User") port=8081 ;;
        "Product") port=8082 ;;
        "Order") port=8083 ;;
    esac
    
    echo -n "🔍 $service Service H2 Console... "
    if curl -s -f "http://localhost:$port/h2-console" > /dev/null 2>&1; then
        echo "✅ Available at http://localhost:$port/h2-console"
    else
        echo "❌ Not accessible"
    fi
done

echo ""
echo "📊 Process Information:"
echo "======================="

# Show running Java processes
echo "🔍 Java processes:"
ps aux | grep java | grep -E "(user-service|product-service|order-service|api-gateway)" | grep -v grep | while read line; do
    echo "   📋 $line"
done

echo ""
echo "🔌 Port Usage:"
echo "=============="

for port in 8080 8081 8082 8083; do
    local pid=$(lsof -ti:$port 2>/dev/null)
    if [ ! -z "$pid" ]; then
        local process=$(ps -p $pid -o comm= 2>/dev/null)
        echo "   🔌 Port $port: PID $pid ($process)"
    else
        echo "   🔌 Port $port: Not in use"
    fi
done

echo ""
echo "📁 Data Directories:"
echo "===================="

for dir in "data" "uploads/products" "logs"; do
    if [ -d "$dir" ]; then
        local size=$(du -sh "$dir" 2>/dev/null | cut -f1)
        echo "   📁 $dir: $size"
    else
        echo "   📁 $dir: Not found"
    fi
done

echo ""
echo "✅ Health check completed!"