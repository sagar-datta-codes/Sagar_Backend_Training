# Day 03 – Spring Core and REST API

**Project:** Customer Management API  
**Technologies:** Java 21, Spring Boot, Maven

## What I learned

- **IoC:** Spring manages the creation of objects.
- **Beans:** Objects managed by the Spring container.
- **Constructor Injection:** Passing dependencies through constructors.
- **Layered Architecture:** Separating code into Controller, Service and Repository layers.
- **REST API:** Handling HTTP requests using GET, POST, PUT and DELETE.
- **DTOs:** Using separate classes for request and response data.
- **Application Properties:** Configuring application settings.

## What I implemented

Created a Customer Management REST API using Spring Boot.

The application supports:
- Adding a new customer.
- Retrieving all customers.
- Retrieving a customer by ID.
- Updating customer details.
- Deleting a customer.

## Implementation details

- Used Java records for the model and DTOs.
- Used `HashMap` for in-memory customer storage.
- Followed Controller → Service → Repository architecture.
- Used constructor injection instead of field injection.
- Added request validation using `@NotBlank` and `@Email`.
- Handled customers that are not found using HTTP 404.
- Added Swagger UI for API documentation.

## Testing and execution

- Ran `mvn clean test` successfully. All 4 service tests passed.
- Started the Spring Boot application successfully.
- Opened Swagger UI to view the available API endpoints.

## What I understood

I learned how Spring Boot manages dependencies and how different layers work together to handle an API request. I also understood how DTOs separate incoming request data from application data.

**Next:** Practice testing the CRUD endpoints and understand the complete request flow from Controller to Repository.