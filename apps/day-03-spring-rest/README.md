# Day 3 - Customer Management API

A beginner-friendly Spring Boot REST API that demonstrates IoC, Spring beans, constructor injection, layered architecture, request/response DTOs, application properties, and in-memory CRUD.

## Technology

- Java 21
- Spring Boot 4.1.2
- Maven
- Spring MVC
- Jakarta Bean Validation
- springdoc-openapi / Swagger UI
- Java `HashMap` for temporary in-memory storage

## Project structure

```text
src/main/java/com/example/customermanagement/
├── CustomerManagementApiApplication.java
├── controller/CustomerController.java
├── service/CustomerService.java
├── repository/CustomerRepository.java
├── model/Customer.java
└── dto/
    ├── CustomerRequest.java
    └── CustomerResponse.java
src/main/resources/application.properties
src/test/java/com/example/customermanagement/service/CustomerServiceTest.java
```

## How the layers work

`Client -> Controller -> Service -> Repository -> HashMap`

- **Controller:** maps HTTP requests to Java methods and returns HTTP responses.
- **Service:** contains customer operations and maps the internal model to response DTOs.
- **Repository:** stores and retrieves customers in a `HashMap`.
- **Model:** internal `Customer` record.
- **DTOs:** `CustomerRequest` receives name/email; `CustomerResponse` returns ID/name/email.

Spring creates the `@RestController`, `@Service`, and `@Repository` beans. Dependencies are supplied through constructors. There is no field injection.

## Requirements

Install JDK 21 and Maven. Check them in PowerShell:

```powershell
java -version
mvn -version
```

## Run

From this folder:

```powershell
mvn spring-boot:run
```

The API runs at `http://localhost:8080`.

## API endpoints

| Method | URL | Success status | Purpose |
|---|---|---:|---|
| POST | `/api/customers` | 201 | Create a customer |
| GET | `/api/customers` | 200 | List all customers |
| GET | `/api/customers/{id}` | 200 | Get one customer |
| PUT | `/api/customers/{id}` | 200 | Replace a customer's name and email |
| DELETE | `/api/customers/{id}` | 204 | Delete a customer |

Unknown customer IDs return `404 Not Found`.

### Example POST/PUT JSON

```json
{
  "name": "Himesh",
  "email": "himesh@example.com"
}
```

The server generates the ID. Do not include an ID in the request body.

Requests are validated: name cannot be blank, and email must be a valid, non-blank email address. Invalid request bodies return `400 Bad Request`.

## Swagger / OpenAPI

After starting the app, open:

- Swagger UI: `http://localhost:8080/swagger-ui/index.html`
- OpenAPI JSON: `http://localhost:8080/v3/api-docs`

## Run tests

```powershell
mvn test
```

The service tests cover create/read, update, delete, and the not-found case. Run the validation checks against the running API using Swagger UI or Postman.

## Important learning note

This project uses in-memory storage, not MySQL. All customers are lost when the application stops. This is intentional for Day 3; database persistence can be added in a later exercise.

## Day 3 completion evidence

Before marking the task complete, run the app on your computer, run `mvn test`, and capture screenshots showing successful POST, GET, PUT, DELETE, and Swagger UI requests. The project files are prepared, but these local runtime checks still need to be performed in your environment.
