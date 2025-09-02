#!/bin/bash

# QuickShop E-Commerce Platform - Stop All Services Script

echo "🛑 Stopping QuickShop E-Commerce Platform..."
echo "=============================================="

# Create .pids directory if it doesn't exist
mkdir -p .pids

# Function to stop a service by PID
stop_service() {
    local service_name=$1
    local pid_file=".pids/${service_name}.pid"
    
    if [ -f "$pid_file" ]; then
        local pid=$(cat "$pid_file")
        if ps -p $pid > /dev/null 2>&1; then
            echo "🛑 Stopping $service_name (PID: $pid)..."
            kill $pid
            
            # Wait for process to stop
            local count=0
            while ps -p $pid > /dev/null 2>&1 && [ $count -lt 30 ]; do
                sleep 1
                count=$((count + 1))
            done
            
            if ps -p $pid > /dev/null 2>&1; then
                echo "⚠️  Force killing $service_name (PID: $pid)..."
                kill -9 $pid
            fi
            
            echo "✅ $service_name stopped"
        else
            echo "ℹ️  $service_name was not running"
        fi
        rm -f "$pid_file"
    else
        echo "ℹ️  No PID file found for $service_name"
    fi
}

# Stop services in reverse order
stop_service "api-gateway"
stop_service "order-service"
stop_service "product-service"
stop_service "user-service"

# Also try to kill any remaining Java processes running our services
echo ""
echo "🔍 Checking for any remaining service processes..."

# Kill any remaining processes on our ports
for port in 8080 8081 8082 8083; do
    pid=$(lsof -ti:$port 2>/dev/null)
    if [ ! -z "$pid" ]; then
        echo "🛑 Killing process on port $port (PID: $pid)..."
        kill -9 $pid 2>/dev/null
    fi
done

# Clean up log files if they exist
if [ -d "logs" ]; then
    echo ""
    echo "🧹 Cleaning up log files..."
    rm -f logs/*.log
fi

echo ""
echo "✅ All QuickShop services have been stopped!"
echo "=============================================="