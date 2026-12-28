# Day 5 — JUnit, Mockito and Customer Search

Standalone Day 5 training project for Java 21 and Spring Boot. This project extends the Customer API with a searchable customer endpoint and automated tests.

## Scope aligned to the Week 1 Day 5 plan

- JUnit 5 tests and assertions.
- Mockito mocks, stubbing and interaction verification.
- Service-layer unit tests.
- Controller slice tests with MockMvc.
- Repository tests against the embedded H2 database.
- Spring Boot integration tests.
- Search by name/email with pagination and sorting.
- Maven test/verification workflow.

## Project layout

```text
.github/workflows/customer-api.yml

apps/day-05-junit-mockito/
├── pom.xml
├── README.md
├── REPORT.md
├── Day05-Search.postman_collection.json
├── evidence/
│   └── day-05-verification-template.md
└── src/
    ├── main/
    └── test/
```

## Requirements

- JDK 21
- Maven 3.9+ (or a Maven wrapper if you add one)

Check your tools:

```powershell
java -version
mvn -version
```

## Run the tests

From this folder (the folder containing `pom.xml`):

```powershell
mvn clean test
mvn clean verify
```

To run one test class:

```powershell
mvn -Dtest=CustomerServiceTest test
mvn -Dtest=CustomerControllerTest test
mvn -Dtest=CustomerRepositoryTest test
mvn -Dtest=CustomerApplicationTests test
```

## Run the API

```powershell
mvn spring-boot:run
```

Open Swagger UI at:

http://localhost:8080/swagger-ui/index.html

## Search endpoint

```http
GET /api/customers/search?keyword=laksh&page=0&size=5&sort=name,asc
```

Search is case-insensitive and supports partial matches in customer name and email. Pages start at zero. Page size is limited to 1–100. Supported sort fields are `id`, `name`, and `email`; directions are `asc` and `desc`.

## Test classes

- `CustomerServiceTest`: service rules with a mocked repository (`@Mock`, `@InjectMocks`, `when`, `thenReturn`, `verify`).
- `CustomerControllerTest`: controller HTTP contract using `@WebMvcTest`, `MockMvc`, and a mocked service.
- `CustomerRepositoryTest`: repository behavior against H2.
- `CustomerApplicationTests`: end-to-end Spring application tests through MockMvc.

## Verification note

Integrated into `apps/day-05-junit-mockito/` and verified with `mvn -B clean verify` on 2026-12-28 (JDK 21.0.13.1, Apache Maven 3.10.3): **87 tests run, 0 failures, 0 errors, 0 skipped — BUILD SUCCESS**. See [REPORT.md](REPORT.md) for the per-class breakdown and notes.

The included implementation is a learning reference. Read and reproduce the tests yourself before claiming independent completion.
