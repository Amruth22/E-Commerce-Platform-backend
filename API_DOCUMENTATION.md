# QuickShop E-Commerce Platform - API Documentation

## Overview
QuickShop is a microservices-based e-commerce platform with the following services:
- **API Gateway** (Port 8080) - Routes requests to microservices
- **User Service** (Port 8081) - User management and authentication
- **Product Service** (Port 8082) - Product catalog management
- **Order Service** (Port 8083) - Order processing and management

## Base URLs
- **API Gateway**: `http://localhost:8080`
- **Direct Service Access**:
  - User Service: `http://localhost:8081`
  - Product Service: `http://localhost:8082`
  - Order Service: `http://localhost:8083`

## Authentication
The platform uses JWT (JSON Web Tokens) for authentication. Include the token in the Authorization header:
```
Authorization: Bearer <your-jwt-token>
```

---

## User Service APIs

### Authentication Endpoints

#### Register User
```http
POST /auth/register
Content-Type: application/json

{
  "username": "john_doe",
  "email": "john@example.com",
  "password": "password123",
  "firstName": "John",
  "lastName": "Doe",
  "phoneNumber": "+1-555-0123",
  "address": "123 Main St",
  "city": "Springfield",
  "country": "USA",
  "postalCode": "12345"
}
```

#### Login User
```http
POST /auth/login
Content-Type: application/json

{
  "usernameOrEmail": "john_doe",
  "password": "password123"
}
```

#### Check Username Availability
```http
GET /auth/check-username/{username}
```

#### Check Email Availability
```http
GET /auth/check-email/{email}
```

### User Management Endpoints

#### Get User Profile
```http
GET /users/profile
Authorization: Bearer <token>
```

#### Update User Profile
```http
PUT /users/profile
Authorization: Bearer <token>
Content-Type: application/json

{
  "email": "newemail@example.com",
  "firstName": "John",
  "lastName": "Doe",
  "phoneNumber": "+1-555-0123",
  "address": "456 New St",
  "city": "Springfield",
  "country": "USA",
  "postalCode": "12345"
}
```

#### Get All Users (Admin Only)
```http
GET /users
Authorization: Bearer <admin-token>
```

#### Get User by ID (Admin Only)
```http
GET /users/{id}
Authorization: Bearer <admin-token>
```

#### Delete User (Admin Only)
```http
DELETE /users/{id}
Authorization: Bearer <admin-token>
```

---

## Product Service APIs

### Product Management

#### Create Product
```http
POST /products
Content-Type: application/json

{
  "name": "iPhone 15 Pro",
  "description": "Latest iPhone with advanced features",
  "price": 999.99,
  "category": "Electronics",
  "brand": "Apple",
  "stockQuantity": 50,
  "weight": 0.221,
  "dimensions": "159.9 x 76.7 x 8.25 mm",
  "color": "Space Black",
  "size": "128GB",
  "material": "Titanium",
  "warrantyPeriod": "1 Year",
  "discountPercentage": 0,
  "rating": 4.8,
  "reviewCount": 1250,
  "imageUrls": ["image1.jpg", "image2.jpg"],
  "tags": ["smartphone", "apple", "5g"]
}
```

#### Get All Products
```http
GET /products?page=0&size=10&sortBy=name&sortDir=asc
```

#### Get Product by ID
```http
GET /products/{id}
```

#### Update Product
```http
PUT /products/{id}
Content-Type: application/json

{
  "name": "Updated Product Name",
  "description": "Updated description",
  "price": 899.99,
  "stockQuantity": 45
}
```

#### Delete Product
```http
DELETE /products/{id}
```

### Product Search and Filtering

#### Search Products
```http
GET /products/search?keyword=iphone&page=0&size=10&sortBy=price&sortDir=asc
```

#### Filter Products
```http
GET /products/filter?category=Electronics&brand=Apple&minPrice=500&maxPrice=1500&page=0&size=10
```

#### Get Products by Category
```http
GET /products/category/{category}?page=0&size=10
```

#### Get Products by Brand
```http
GET /products/brand/{brand}
```

#### Get Featured Products
```http
GET /products/featured
```

#### Get Discounted Products
```http
GET /products/discounted
```

### Product Metadata

#### Get All Categories
```http
GET /products/categories
```

#### Get All Brands
```http
GET /products/brands
```

### Product Management

#### Update Stock
```http
PATCH /products/{id}/stock?quantity=100
```

#### Update Rating
```http
PATCH /products/{id}/rating?rating=4.5&reviewCount=150
```

---

## Order Service APIs

### Order Management

#### Create Order
```http
POST /orders
Content-Type: application/json

{
  "userId": 1,
  "totalAmount": 1299.98,
  "discountAmount": 50.00,
  "taxAmount": 104.00,
  "shippingAmount": 15.99,
  "shippingAddress": {
    "firstName": "John",
    "lastName": "Doe",
    "addressLine1": "123 Main St",
    "addressLine2": "Apt 4B",
    "city": "Springfield",
    "state": "IL",
    "postalCode": "62701",
    "country": "USA",
    "phone": "+1-555-0123"
  },
  "billingAddress": {
    "firstName": "John",
    "lastName": "Doe",
    "addressLine1": "123 Main St",
    "city": "Springfield",
    "state": "IL",
    "postalCode": "62701",
    "country": "USA",
    "phone": "+1-555-0123"
  },
  "orderItems": [
    {
      "productId": 1,
      "productName": "iPhone 15 Pro",
      "quantity": 1,
      "unitPrice": 999.99,
      "discountAmount": 50.00
    },
    {
      "productId": 2,
      "productName": "iPhone Case",
      "quantity": 1,
      "unitPrice": 29.99,
      "discountAmount": 0.00
    }
  ],
  "paymentMethod": "Credit Card",
  "notes": "Please handle with care"
}
```

#### Get All Orders
```http
GET /orders?page=0&size=10&sortBy=createdAt&sortDir=desc
```

#### Get Order by ID
```http
GET /orders/{id}
```

#### Get Order by Order Number
```http
GET /orders/number/{orderNumber}
```

#### Update Order
```http
PUT /orders/{id}
Content-Type: application/json

{
  "shippingAddress": {
    "firstName": "John",
    "lastName": "Doe",
    "addressLine1": "456 New Address",
    "city": "Springfield",
    "state": "IL",
    "postalCode": "62701",
    "country": "USA"
  },
  "notes": "Updated delivery instructions"
}
```

### User Orders

#### Get User Orders
```http
GET /orders/user/{userId}?page=0&size=10
```

#### Get User Orders by Status
```http
GET /orders/user/{userId}/status/{status}
```

### Order Status Management

#### Update Order Status
```http
PATCH /orders/{id}/status?status=SHIPPED
```

#### Update Payment Status
```http
PATCH /orders/{id}/payment-status?paymentStatus=PAID
```

#### Cancel Order
```http
DELETE /orders/{id}
```

### Order Queries

#### Get Orders by Status
```http
GET /orders/status/{status}?page=0&size=10
```

#### Get Orders to Ship
```http
GET /orders/to-ship
```

#### Get Recent Orders
```http
GET /orders/recent?limit=10
```

### Order Statistics

#### Get Order Count by Status
```http
GET /orders/statistics/count/{status}
```

#### Get Total Revenue
```http
GET /orders/statistics/revenue?startDate=2024-01-01T00:00:00&endDate=2024-12-31T23:59:59
```

#### Get Average Order Value
```http
GET /orders/statistics/average-order-value
```

---

## API Gateway Routes

All microservice endpoints can be accessed through the API Gateway using these route patterns:

- **User Service**: `http://localhost:8080/api/users/**`
- **Product Service**: `http://localhost:8080/api/products/**`
- **Order Service**: `http://localhost:8080/api/orders/**`

### Examples:
```http
# Register user through API Gateway
POST http://localhost:8080/api/users/auth/register

# Get products through API Gateway
GET http://localhost:8080/api/products

# Create order through API Gateway
POST http://localhost:8080/api/orders
```

---

## Response Formats

### Success Response
```json
{
  "message": "Operation successful",
  "data": {
    // Response data
  }
}
```

### Error Response
```json
{
  "error": "Error message describing what went wrong"
}
```

### Paginated Response
```json
{
  "content": [
    // Array of items
  ],
  "currentPage": 0,
  "totalItems": 100,
  "totalPages": 10,
  "hasNext": true,
  "hasPrevious": false
}
```

---

## Status Codes

- **200 OK** - Request successful
- **201 Created** - Resource created successfully
- **400 Bad Request** - Invalid request data
- **401 Unauthorized** - Authentication required
- **403 Forbidden** - Access denied
- **404 Not Found** - Resource not found
- **500 Internal Server Error** - Server error

---

## Order Status Values

- `PENDING` - Order created, awaiting payment
- `CONFIRMED` - Payment confirmed
- `PROCESSING` - Order being prepared
- `SHIPPED` - Order shipped
- `DELIVERED` - Order delivered
- `CANCELLED` - Order cancelled
- `RETURNED` - Order returned

## Payment Status Values

- `PENDING` - Payment not processed
- `PAID` - Payment successful
- `FAILED` - Payment failed
- `REFUNDED` - Payment refunded

---

## Testing the APIs

### Using cURL

1. **Register a user:**
```bash
curl -X POST http://localhost:8080/api/users/auth/register \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","email":"test@example.com","password":"password123","firstName":"Test","lastName":"User"}'
```

2. **Login:**
```bash
curl -X POST http://localhost:8080/api/users/auth/login \
  -H "Content-Type: application/json" \
  -d '{"usernameOrEmail":"testuser","password":"password123"}'
```

3. **Get products:**
```bash
curl http://localhost:8080/api/products
```

### Using Postman

Import the following collection URL or create requests manually using the endpoints above:
- Base URL: `http://localhost:8080`
- Add Authorization header with Bearer token for protected endpoints

---

## Database Access

### H2 Console Access
- **User Service**: http://localhost:8081/h2-console
- **Product Service**: http://localhost:8082/h2-console  
- **Order Service**: http://localhost:8083/h2-console

**Connection Details:**
- JDBC URL: `jdbc:h2:file:./data/{service-name}`
- Username: `sa`
- Password: `password`

---

## Health Checks

Monitor service health using these endpoints:
- **API Gateway**: http://localhost:8080/actuator/health
- **User Service**: http://localhost:8081/actuator/health
- **Product Service**: http://localhost:8082/actuator/health
- **Order Service**: http://localhost:8083/actuator/health