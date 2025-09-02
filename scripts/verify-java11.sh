#!/bin/bash

# QuickShop E-Commerce Platform - Java 11 Compatibility Verification Script

echo "☕ Java 11 Compatibility Verification for QuickShop"
echo "=================================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to check Java version
check_java_version() {
    echo -n "🔍 Checking Java version... "
    
    if command -v java &> /dev/null; then
        java_version=$(java -version 2>&1 | head -n 1 | cut -d'"' -f2)
        major_version=$(echo $java_version | cut -d'.' -f1)
        
        # Handle Java 9+ versioning (e.g., 11.0.28) vs older (e.g., 1.8.0)
        if [[ $major_version == "1" ]]; then
            major_version=$(echo $java_version | cut -d'.' -f2)
        fi
        
        if [[ $major_version -ge 11 ]]; then
            echo -e "${GREEN}✅ Java $java_version (Compatible)${NC}"
            return 0
        else
            echo -e "${RED}❌ Java $java_version (Requires Java 11+)${NC}"
            return 1
        fi
    else
        echo -e "${RED}❌ Java not found${NC}"
        return 1
    fi
}

# Function to check Maven version
check_maven_version() {
    echo -n "🔍 Checking Maven version... "
    
    if command -v mvn &> /dev/null; then
        maven_version=$(mvn -version 2>&1 | head -n 1 | grep -o '[0-9]\+\.[0-9]\+\.[0-9]\+')
        major_version=$(echo $maven_version | cut -d'.' -f1)
        minor_version=$(echo $maven_version | cut -d'.' -f2)
        
        if [[ $major_version -gt 3 ]] || [[ $major_version -eq 3 && $minor_version -ge 6 ]]; then
            echo -e "${GREEN}✅ Maven $maven_version (Compatible)${NC}"
            return 0
        else
            echo -e "${RED}❌ Maven $maven_version (Requires Maven 3.6+)${NC}"
            return 1
        fi
    else
        echo -e "${RED}❌ Maven not found${NC}"
        return 1
    fi
}

# Function to verify Spring Boot version in pom.xml files
check_spring_boot_version() {
    echo "🔍 Checking Spring Boot versions in pom.xml files..."
    
    local compatible=true
    
    for service in api-gateway user-service product-service order-service; do
        if [ -f "$service/pom.xml" ]; then
            spring_version=$(grep -A 1 "spring-boot-starter-parent" "$service/pom.xml" | grep "<version>" | sed 's/.*<version>\(.*\)<\/version>.*/\1/' | tr -d ' ')
            
            if [[ $spring_version == 2.7.* ]]; then
                echo -e "   📦 $service: Spring Boot $spring_version ${GREEN}✅${NC}"
            else
                echo -e "   📦 $service: Spring Boot $spring_version ${RED}❌ (Should be 2.7.x)${NC}"
                compatible=false
            fi
        else
            echo -e "   📦 $service: ${YELLOW}⚠️  pom.xml not found${NC}"
            compatible=false
        fi
    done
    
    return $compatible
}

# Function to check for Jakarta vs Javax imports
check_imports() {
    echo "🔍 Checking for Java 11 compatible imports (javax vs jakarta)..."
    
    local jakarta_found=false
    
    # Search for jakarta imports in Java files
    if find . -name "*.java" -type f -exec grep -l "import jakarta\." {} \; 2>/dev/null | head -1 > /dev/null; then
        echo -e "${RED}❌ Found Jakarta imports (incompatible with Java 11):${NC}"
        find . -name "*.java" -type f -exec grep -l "import jakarta\." {} \; 2>/dev/null | head -5 | while read file; do
            echo "   📄 $file"
        done
        jakarta_found=true
    else
        echo -e "${GREEN}✅ All imports use javax (Java 11 compatible)${NC}"
    fi
    
    return $jakarta_found
}

# Function to check JWT library version
check_jwt_version() {
    echo "🔍 Checking JWT library versions..."
    
    local compatible=true
    
    for service in api-gateway user-service; do
        if [ -f "$service/pom.xml" ]; then
            jwt_version=$(grep -A 2 "jjwt-api" "$service/pom.xml" | grep "<version>" | sed 's/.*<version>\(.*\)<\/version>.*/\1/' | tr -d ' ')
            
            if [[ $jwt_version == 0.11.* ]]; then
                echo -e "   🔐 $service: JWT $jwt_version ${GREEN}✅${NC}"
            else
                echo -e "   🔐 $service: JWT $jwt_version ${RED}❌ (Should be 0.11.x)${NC}"
                compatible=false
            fi
        fi
    done
    
    return $compatible
}

# Function to test compilation
test_compilation() {
    echo "🔍 Testing compilation with Java 11..."
    
    local services=("user-service" "product-service" "order-service" "api-gateway")
    local all_compiled=true
    
    for service in "${services[@]}"; do
        echo -n "   📦 Compiling $service... "
        
        cd "$service" 2>/dev/null || {
            echo -e "${RED}❌ Directory not found${NC}"
            all_compiled=false
            continue
        }
        
        if mvn clean compile -q > /dev/null 2>&1; then
            echo -e "${GREEN}✅ Success${NC}"
        else
            echo -e "${RED}❌ Failed${NC}"
            all_compiled=false
        fi
        
        cd .. 2>/dev/null
    done
    
    return $all_compiled
}

# Main verification process
echo ""
echo "🔧 Environment Verification:"
echo "============================"

java_ok=false
maven_ok=false

if check_java_version; then
    java_ok=true
fi

if check_maven_version; then
    maven_ok=true
fi

echo ""
echo "📦 Project Configuration Verification:"
echo "======================================"

spring_ok=true
imports_ok=true
jwt_ok=true

if ! check_spring_boot_version; then
    spring_ok=false
fi

echo ""

if check_imports; then
    imports_ok=false
fi

echo ""

if ! check_jwt_version; then
    jwt_ok=false
fi

echo ""
echo "🏗️  Compilation Test:"
echo "===================="

compilation_ok=true
if ! test_compilation; then
    compilation_ok=false
fi

echo ""
echo "📋 Verification Summary:"
echo "======================="

if $java_ok; then
    echo -e "   ☕ Java Version: ${GREEN}✅ Compatible${NC}"
else
    echo -e "   ☕ Java Version: ${RED}❌ Incompatible${NC}"
fi

if $maven_ok; then
    echo -e "   🔨 Maven Version: ${GREEN}✅ Compatible${NC}"
else
    echo -e "   🔨 Maven Version: ${RED}❌ Incompatible${NC}"
fi

if $spring_ok; then
    echo -e "   🍃 Spring Boot: ${GREEN}✅ Java 11 Compatible (2.7.x)${NC}"
else
    echo -e "   🍃 Spring Boot: ${RED}❌ Incompatible Version${NC}"
fi

if $imports_ok; then
    echo -e "   📦 Imports: ${GREEN}✅ Using javax (Java 11 Compatible)${NC}"
else
    echo -e "   📦 Imports: ${RED}❌ Using jakarta (Java 17+ only)${NC}"
fi

if $jwt_ok; then
    echo -e "   🔐 JWT Library: ${GREEN}✅ Java 11 Compatible (0.11.x)${NC}"
else
    echo -e "   🔐 JWT Library: ${RED}❌ Incompatible Version${NC}"
fi

if $compilation_ok; then
    echo -e "   🏗️  Compilation: ${GREEN}✅ All services compile successfully${NC}"
else
    echo -e "   🏗️  Compilation: ${RED}❌ Some services failed to compile${NC}"
fi

echo ""

# Final result
if $java_ok && $maven_ok && $spring_ok && $imports_ok && $jwt_ok && $compilation_ok; then
    echo -e "${GREEN}🎉 SUCCESS: QuickShop is fully compatible with Java 11!${NC}"
    echo ""
    echo "✅ You can now run the platform with:"
    echo "   ./scripts/start-all-services.sh"
    exit 0
else
    echo -e "${RED}❌ FAILED: QuickShop has Java 11 compatibility issues${NC}"
    echo ""
    echo "🔧 Please fix the issues above before running the platform."
    exit 1
fi