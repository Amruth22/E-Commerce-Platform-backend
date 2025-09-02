# QuickShop E-Commerce Platform

A microservices-based e-commerce platform built with Spring Boot and Angular.

## Architecture Overview

### Backend Services
- **API Gateway**: Spring Cloud Gateway (Port 8080)
- **User Service**: User management and JWT authentication (Port 8081)
- **Product Service**: Product catalog and search (Port 8082)
- **Order Service**: Order processing workflow (Port 8083)

### Frontend
- **Angular SPA**: User interface (Port 4200)

## Technology Stack
- **Backend**: Java 11, Spring Boot 2.7.18, Spring Cloud Gateway, H2 Database, JWT
- **Frontend**: Angular, TypeScript (Next Phase)
- **Build Tool**: Maven
- **Database**: H2 (File-based)
- **Security**: JWT Authentication, BCrypt Password Encoding

## Project Structure
```
quickshop/
├── api-gateway/          # Spring Cloud Gateway
├── user-service/         # User management microservice
├── product-service/      # Product catalog microservice
├── order-service/        # Order processing microservice
├── frontend/             # Angular application
└── uploads/              # File storage for product images
```

## Quick Start

### Prerequisites
- **Java 11+** (Tested with OpenJDK 11.0.28)
- **Maven 3.6+**
- **Git**

### 🚀 One-Command Setup

#### **Linux/Mac:**
```bash
# Make scripts executable
chmod +x scripts/*.sh

# Start all services
./scripts/start-all-services.sh

# Initialize with sample data
./scripts/sample-data.sh

# Check service health
./scripts/check-services.sh
```

#### **Windows:**
```cmd
# Start all services (opens 4 command windows)
scripts\start-all-services.bat

# Initialize with sample data
scripts\sample-data.bat

# Check service health
scripts\check-services.bat

# Test APIs
scripts\test-apis.bat
```

### Manual Setup

**Linux/Mac:**
1. Start User Service: `cd user-service && mvn spring-boot:run`
2. Start Product Service: `cd product-service && mvn spring-boot:run`
3. Start Order Service: `cd order-service && mvn spring-boot:run`
4. Start API Gateway: `cd api-gateway && mvn spring-boot:run`

**Windows:**
1. Start User Service: `cd user-service && mvn spring-boot:run "-Dspring-boot.run.profiles=dev"`
2. Start Product Service: `cd product-service && mvn spring-boot:run "-Dspring-boot.run.profiles=dev"`
3. Start Order Service: `cd order-service && mvn spring-boot:run "-Dspring-boot.run.profiles=dev"`
4. Start API Gateway: `cd api-gateway && mvn spring-boot:run "-Dspring-boot.run.profiles=dev"`

## Service Endpoints
- **API Gateway**: http://localhost:8080 (Main entry point)
- **User Service**: http://localhost:8081 (Direct access)
- **Product Service**: http://localhost:8082 (Direct access)
- **Order Service**: http://localhost:8083 (Direct access)

## Key Features Implemented

### 🔐 User Management
- User registration and authentication
- JWT token-based security
- Profile management
- Role-based access control (USER/ADMIN)

### 📦 Product Catalog
- Complete product CRUD operations
- Advanced search and filtering
- Category and brand management
- Stock management
- Product ratings and reviews

### 🛒 Order Processing
- Order creation and management
- Order status tracking
- Payment status handling
- Order history and statistics
- Shipping and billing address management

### 🌐 API Gateway
- Centralized routing to microservices
- CORS configuration
- Health check aggregation
- Load balancing ready

### 💾 Database
- H2 file-based databases for each service
- Automatic schema generation
- Database console access for debugging

### 🔧 DevOps & Monitoring
- Health check endpoints
- Actuator integration
- Comprehensive logging
- Environment profiles (dev/test/prod)
- Automated startup scripts

## Development Status
- [x] Project Structure
- [x] API Gateway Implementation
- [x] User Service Implementation
- [x] Product Service Implementation
- [x] Order Service Implementation
- [x] JWT Authentication & Security
- [x] H2 Database Integration
- [x] RESTful APIs
- [x] Service Health Monitoring
- [x] Startup & Management Scripts
- [x] Sample Data Initialization
- [x] Comprehensive Documentation
- [ ] Frontend Implementation (Next Phase)