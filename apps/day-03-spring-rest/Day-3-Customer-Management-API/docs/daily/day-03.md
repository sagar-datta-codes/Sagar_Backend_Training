# Day 03 Learning Log - Spring Core and REST Service Skeleton

**Project:** Customer Management API  
**Stack:** Java 21, Spring Boot 4.1.2, Maven  
**Storage:** In-memory `HashMap`

## Concepts covered

- IoC: Spring manages object creation and wiring.
- Beans: objects managed by the Spring container.
- Constructor injection: dependencies are passed through constructors.
- Layered architecture: controller -> service -> repository.
- Controllers: map HTTP requests to application methods.
- DTOs: separate request data from response data.
- `application.properties`: application name and server port.

## Task

Implement customer create, list, get-by-ID, update, and delete operations with request/response DTOs and in-memory storage.

## Design decisions

- Used Java records for the internal model and DTOs.
- Used a `HashMap<Long, Customer>` in the repository; no database is used.
- Used constructor injection in the controller and service; no field injection.
- Returned 201 for create, 200 for reads/updates, 204 for delete, and 404 for unknown IDs.
- Added Swagger UI through springdoc-openapi.

## Verification record - fill after running locally

- [ ] `mvn test` passes.
- [ ] POST creates a customer (201).
- [ ] GET list and GET by ID work (200).
- [ ] PUT updates a customer (200).
- [ ] DELETE removes a customer (204).
- [ ] Unknown ID returns 404.
- [ ] Swagger UI and `/v3/api-docs` open.
- [ ] Git diff reviewed; no field injection.

**Self-quiz score:** ___ / 5  
**Git commit / PR:** ____________________  
**CI link:** ____________________  
**Blockers and attempts:** ____________________  
**Next step:** ____________________


## Review improvements

- Added `spring-boot-starter-validation` to the Maven dependencies.
- Added `@NotBlank` and `@Email` constraints to `CustomerRequest`.
- Added `@Valid` to POST and PUT request bodies so invalid input is rejected with HTTP 400.
- Confirmed the service uses `ResponseStatusException(HttpStatus.NOT_FOUND, ...)` for missing customer IDs, which maps to HTTP 404.
- Local execution (`mvn test` and live HTTP requests) must still be completed on the learner's machine before claiming runtime verification.
