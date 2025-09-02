# QuickShop E-Commerce Platform - Setup Guide

## Prerequisites

Before setting up QuickShop, ensure you have the following installed:

### Required Software
- **Java 11 or higher** - [Download here](https://adoptium.net/) (Tested with OpenJDK 11.0.28)
- **Maven 3.6 or higher** - [Download here](https://maven.apache.org/download.cgi)
- **Git** - [Download here](https://git-scm.com/downloads)

### Optional Tools
- **Postman** - For API testing
- **cURL** - For command-line API testing
- **jq** - For JSON processing in scripts

### System Requirements
- **RAM**: Minimum 4GB, Recommended 8GB
- **Disk Space**: At least 2GB free space
- **Ports**: 8080, 8081, 8082, 8083 must be available

---

## Quick Start

### 1. Clone the Repository
```bash
git clone <repository-url>
cd E-Commerce-Platform---QuickShop-
```

### 2. Make Scripts Executable
```bash
chmod +x scripts/*.sh
```

### 3. Start All Services
```bash
./scripts/start-all-services.sh
```

### 4. Initialize Sample Data
```bash
./scripts/sample-data.sh
```

### 5. Verify Installation
```bash
./scripts/check-services.sh
```

---

## Detailed Setup Instructions

### Step 1: Environment Preparation

#### Verify Java Installation
```bash
java -version
# Should show Java 11 or higher
```

#### Verify Maven Installation
```bash
mvn -version
# Should show Maven 3.6 or higher
```

#### Check Port Availability
```bash
# Check if required ports are free
lsof -i :8080  # API Gateway
lsof -i :8081  # User Service
lsof -i :8082  # Product Service
lsof -i :8083  # Order Service
```

### Step 2: Project Structure Overview
```
quickshop/
├── api-gateway/          # Spring Cloud Gateway (Port 8080)
├── user-service/         # User Management Service (Port 8081)
├── product-service/      # Product Catalog Service (Port 8082)
├── order-service/        # Order Processing Service (Port 8083)
├── scripts/              # Utility scripts
├── data/                 # H2 database files (created automatically)
├── uploads/              # File storage (created automatically)
└── logs/                 # Service logs (created automatically)
```

### Step 3: Manual Service Startup

If you prefer to start services manually:

#### Start User Service
```bash
cd user-service
mvn clean compile
mvn spring-boot:run -Dspring-boot.run.profiles=dev
```

#### Start Product Service (in new terminal)
```bash
cd product-service
mvn clean compile
mvn spring-boot:run -Dspring-boot.run.profiles=dev
```

#### Start Order Service (in new terminal)
```bash
cd order-service
mvn clean compile
mvn spring-boot:run -Dspring-boot.run.profiles=dev
```

#### Start API Gateway (in new terminal)
```bash
cd api-gateway
mvn clean compile
mvn spring-boot:run -Dspring-boot.run.profiles=dev
```

### Step 4: Verify Services

#### Check Service Health
```bash
# API Gateway
curl http://localhost:8080/actuator/health

# User Service
curl http://localhost:8081/actuator/health

# Product Service
curl http://localhost:8082/actuator/health

# Order Service
curl http://localhost:8083/actuator/health
```

#### Test API Gateway Routing
```bash
# Test user service route
curl http://localhost:8080/health/users

# Test product service route
curl http://localhost:8080/health/products

# Test order service route
curl http://localhost:8080/health/orders
```

---

## Configuration

### Environment Profiles

The platform supports three profiles:

#### Development (default)
- H2 file databases in `./data/` directory
- Debug logging enabled
- H2 console accessible

#### Test
- H2 in-memory databases
- Minimal logging
- Suitable for automated testing

#### Production
- H2 file databases with production settings
- Info-level logging
- H2 console disabled

### Switching Profiles

#### Using Maven
```bash
mvn spring-boot:run -Dspring-boot.run.profiles=test
```

#### Using Environment Variable
```bash
export SPRING_PROFILES_ACTIVE=prod
mvn spring-boot:run
```

### Database Configuration

#### H2 Database Access
- **User Service**: http://localhost:8081/h2-console
- **Product Service**: http://localhost:8082/h2-console
- **Order Service**: http://localhost:8083/h2-console

**Connection Settings:**
- JDBC URL: `jdbc:h2:file:./data/{service-name}`
- Username: `sa`
- Password: `password`

---

## Testing the Platform

### 1. Register a New User
```bash
curl -X POST http://localhost:8080/api/users/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "password": "password123",
    "firstName": "Test",
    "lastName": "User"
  }'
```

### 2. Login and Get JWT Token
```bash
curl -X POST http://localhost:8080/api/users/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "usernameOrEmail": "testuser",
    "password": "password123"
  }'
```

### 3. Get Products
```bash
curl http://localhost:8080/api/products
```

### 4. Create an Order
```bash
curl -X POST http://localhost:8080/api/orders \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "userId": 1,
    "totalAmount": 999.99,
    "orderItems": [
      {
        "productId": 1,
        "productName": "iPhone 15 Pro",
        "quantity": 1,
        "unitPrice": 999.99
      }
    ]
  }'
```

---

## Troubleshooting

### Common Issues

#### Port Already in Use
```bash
# Find process using the port
lsof -i :8080

# Kill the process
kill -9 <PID>
```

#### Service Won't Start
1. Check Java version: `java -version`
2. Check Maven version: `mvn -version`
3. Check logs in `logs/` directory
4. Verify port availability

#### Database Connection Issues
1. Check if H2 console is accessible
2. Verify database files in `data/` directory
3. Check application.yml configuration

#### API Gateway Routing Issues
1. Ensure all microservices are running
2. Check service health endpoints
3. Verify API Gateway configuration

### Log Files
Service logs are stored in the `logs/` directory:
- `api-gateway.log`
- `user-service.log`
- `product-service.log`
- `order-service.log`

### Useful Commands

#### Stop All Services
```bash
./scripts/stop-all-services.sh
```

#### Check Service Status
```bash
./scripts/check-services.sh
```

#### Clean Build All Services
```bash
# In each service directory
mvn clean install
```

#### Reset Database
```bash
# Stop services first
./scripts/stop-all-services.sh

# Remove database files
rm -rf data/

# Restart services
./scripts/start-all-services.sh
```

---

## Development Setup

### IDE Configuration

#### IntelliJ IDEA
1. Import as Maven project
2. Set Project SDK to Java 11
3. Enable annotation processing
4. Configure run configurations for each service

#### VS Code
1. Install Java Extension Pack
2. Install Spring Boot Extension Pack
3. Configure Java runtime path

### Hot Reload
For development, you can enable hot reload:
```bash
mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Dspring.devtools.restart.enabled=true"
```

### Running Tests
```bash
# Run tests for all services
mvn test

# Run tests for specific service
cd user-service
mvn test
```

---

## Production Deployment

### Building for Production
```bash
# Build all services
for service in api-gateway user-service product-service order-service; do
  cd $service
  mvn clean package -Pprod
  cd ..
done
```

### Running in Production
```bash
# Set production profile
export SPRING_PROFILES_ACTIVE=prod

# Start services with production settings
./scripts/start-all-services.sh
```

### Security Considerations
1. Change default JWT secret keys
2. Use external databases instead of H2
3. Enable HTTPS
4. Configure proper CORS settings
5. Set up monitoring and logging

---

## Next Steps

1. **API Testing**: Use the provided API documentation to test endpoints
2. **Frontend Development**: Build Angular frontend to consume these APIs
3. **Monitoring**: Set up application monitoring and alerting
4. **CI/CD**: Configure continuous integration and deployment
5. **Documentation**: Extend API documentation as needed

---

## Support

For issues and questions:
1. Check the troubleshooting section above
2. Review service logs in the `logs/` directory
3. Verify all prerequisites are met
4. Ensure all required ports are available

---

## Additional Resources

- [API Documentation](API_DOCUMENTATION.md)
- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Spring Cloud Gateway Documentation](https://spring.io/projects/spring-cloud-gateway)
- [H2 Database Documentation](https://www.h2database.com/html/main.html)