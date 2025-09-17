# Customer Address API - MuleSoft Implementation

A comprehensive MuleSoft application for managing customer addresses with Oracle database integration.

## 🚀 Features

- **RESTful API** for customer address management
- **Oracle Database Integration** for persistent storage
- **Complete CRUD Operations** (Create, Read, Update, Delete)
- **Comprehensive Error Handling** with meaningful HTTP status codes
- **Auto-generated UUIDs** for address identification
- **Timestamp Management** for audit trails
- **CloudHub 2.0 Ready** deployment configuration

## 📋 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/api/customers/{customerId}/addresses` | Get all addresses for a customer |
| `GET` | `/api/customers/{customerId}/addresses/{addressId}` | Get a specific address |
| `POST` | `/api/customers/{customerId}/addresses` | Create a new address |
| `PUT` | `/api/customers/{customerId}/addresses/{addressId}` | Update an existing address |
| `PATCH` | `/api/customers/{customerId}/addresses/{addressId}` | Partially update an address |
| `DELETE` | `/api/customers/{customerId}/addresses/{addressId}` | Delete an address |

## 🏗️ Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   HTTP Client   │───▶│   MuleSoft API   │───▶│ Oracle Database │
│                 │    │                  │    │                 │
│ (REST Requests) │◀───│ (Business Logic) │◀───│ (Data Storage)  │
└─────────────────┘    └──────────────────┘    └─────────────────┘
```

## 🛠️ Technology Stack

- **MuleSoft Runtime 4.x**
- **Oracle Database 11g+**
- **Maven** for dependency management
- **DataWeave 2.0** for data transformation
- **APIKit** for API scaffolding

## 📦 Dependencies

- `mule-apikit-module` - API scaffolding and routing
- `mule-http-connector` - HTTP connectivity
- `mule-db-connector` - Database connectivity
- `ojdbc8` - Oracle JDBC driver

## 🚀 Quick Start

### Prerequisites

1. **MuleSoft Anypoint Studio** or **Mule Runtime 4.x**
2. **Oracle Database** (11g or higher)
3. **Java 8** or higher
4. **Maven 3.6+**

### Setup Instructions

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd customer-api-impl
   ```

2. **Database Setup:**
   ```bash
   # Run the Oracle schema script
   sqlplus username/password@database @src/main/resources/oracle-schema.sql
   ```

3. **Configure Database Connection:**
   Update `src/main/resources/config.yaml`:
   ```yaml
   oracle:
     host: "your-oracle-host"
     port: 1521
     database: "your-service-name"
     username: "your-db-username"
     password: "your-db-password"
   ```

4. **Build and Deploy:**
   ```bash
   mvn clean package
   # Deploy to your Mule runtime
   ```

## 📊 Database Schema

The application uses a single table `customer_addresses` with the following structure:

```sql
CREATE TABLE customer_addresses (
    id VARCHAR2(36) PRIMARY KEY,
    customer_id VARCHAR2(50) NOT NULL,
    address_type VARCHAR2(20) NOT NULL,
    street VARCHAR2(255) NOT NULL,
    city VARCHAR2(100) NOT NULL,
    state VARCHAR2(10) NOT NULL,
    zip_code VARCHAR2(20) NOT NULL,
    country VARCHAR2(5) DEFAULT 'US' NOT NULL,
    is_default NUMBER(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

## 🔧 Configuration

### Environment Variables

The application uses the following configuration properties:

- `oracle.host` - Oracle database host
- `oracle.port` - Oracle database port (default: 1521)
- `oracle.database` - Oracle service name or SID
- `oracle.username` - Database username
- `oracle.password` - Database password

### API Console

Access the API console at: `http://localhost:8081/console/`

## 📝 Request/Response Examples

### Create Address (POST)

**Request:**
```json
POST /api/customers/CUST001/addresses
Content-Type: application/json

{
  "type": "home",
  "street": "123 Main St",
  "city": "Anytown",
  "state": "CA",
  "zipCode": "12345",
  "country": "US",
  "isDefault": true
}
```

**Response:**
```json
HTTP/1.1 201 Created
Content-Type: application/json

{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "type": "home",
  "street": "123 Main St",
  "city": "Anytown",
  "state": "CA",
  "zipCode": "12345",
  "country": "US",
  "isDefault": true,
  "createdAt": "2023-12-01T10:30:00Z",
  "updatedAt": "2023-12-01T10:30:00Z"
}
```

## 🚨 Error Handling

The API provides comprehensive error handling:

| Status Code | Description |
|-------------|-------------|
| `200` | Success |
| `201` | Created |
| `400` | Bad Request / Invalid Data |
| `404` | Resource Not Found |
| `405` | Method Not Allowed |
| `406` | Not Acceptable |
| `415` | Unsupported Media Type |
| `500` | Internal Server Error |
| `503` | Database Connection Error |

## 🔍 Testing

### Manual Testing

Use tools like Postman or curl to test the API endpoints:

```bash
# Test health check
curl -X GET http://localhost:8081/api/customers/CUST001/addresses

# Create a new address
curl -X POST http://localhost:8081/api/customers/CUST001/addresses \
  -H "Content-Type: application/json" \
  -d '{"type":"home","street":"123 Main St","city":"Anytown","state":"CA","zipCode":"12345","country":"US","isDefault":true}'
```

### Unit Testing

The project includes MUnit test cases for comprehensive testing coverage.

## 🚀 Deployment

### CloudHub 2.0

Use the provided deployment configuration:

```bash
# Deploy to CloudHub 2.0
mvn clean package deploy -DmuleDeploy
```

### On-Premises

Deploy the JAR file to your Mule Runtime:

```bash
cp target/customer-api-impl-1.0.0-SNAPSHOT-mule-application.jar $MULE_HOME/apps/
```

## 📚 Documentation

- [Database Setup Guide](DATABASE_SETUP.md) - Detailed database configuration
- [Oracle Schema](src/main/resources/oracle-schema.sql) - Database table structure
- [API Specification](src/main/resources/api/) - OpenAPI/RAML specification

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'Add amazing feature'`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support and questions:

- Create an issue in this repository
- Check the [DATABASE_SETUP.md](DATABASE_SETUP.md) for common setup problems
- Review the MuleSoft documentation

## 📈 Roadmap

- [ ] Add pagination support for address listing
- [ ] Implement address validation services
- [ ] Add support for multiple database types
- [ ] Enhance error logging and monitoring
- [ ] Add comprehensive unit and integration tests

---

**Built with ❤️ using MuleSoft Anypoint Platform**
