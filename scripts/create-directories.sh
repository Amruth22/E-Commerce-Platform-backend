#!/bin/bash

# QuickShop E-Commerce Platform - Directory Setup Script

echo "📁 Creating QuickShop Directory Structure..."
echo "============================================="

# Create main directories
echo "Creating main directories..."
mkdir -p data
mkdir -p logs
mkdir -p .pids
mkdir -p uploads/products

# Create service-specific data directories
echo "Creating service data directories..."
mkdir -p data/user-service
mkdir -p data/product-service
mkdir -p data/order-service

# Create upload directories for different environments
echo "Creating upload directories..."
mkdir -p uploads/products-dev
mkdir -p uploads/products-test
mkdir -p uploads/products-prod

# Set permissions
echo "Setting directory permissions..."
chmod 755 data
chmod 755 logs
chmod 755 .pids
chmod 755 uploads
chmod -R 755 uploads/products*

echo ""
echo "✅ Directory structure created successfully!"
echo ""
echo "📋 Created directories:"
echo "   📁 data/                    - Database files"
echo "   📁 logs/                    - Service log files"
echo "   📁 .pids/                   - Process ID files"
echo "   📁 uploads/products/        - Product image uploads"
echo "   📁 uploads/products-dev/    - Development uploads"
echo "   📁 uploads/products-test/   - Test uploads"
echo "   📁 uploads/products-prod/   - Production uploads"
echo ""
echo "🔧 Directory structure is ready for QuickShop services!"