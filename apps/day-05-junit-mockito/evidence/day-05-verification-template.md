# Day 5 verification log

Fill this in only after running the commands locally.

- Date: 2026-12-28
- Java version: OpenJDK 21.0.13.1 (Eclipse Temurin 21.0.13.1+2-LTS)
- Maven version: Apache Maven 3.10.3
- Command: `mvn -B clean verify` (from `apps/day-05-junit-mockito/`)
- Tests run: 87 (`CustomerApplicationTests`: 64, `CustomerServiceTest`: 13, `CustomerControllerTest`: 7, `CustomerRepositoryTest`: 3)
- Failures: 0
- Errors: 0
- Skipped: 0
- Build result: BUILD SUCCESS (25.402 s)
- Notes / blockers: No compilation or test failures. Non-fatal warnings: JVM CDS warning from Mockito `-javaagent` and SpringDoc default-enabled `/v3/api-docs` and `/swagger-ui.html` warnings. Postman collection not run against a live server.

## Independent explanation

- What does JUnit do?
- What does Mockito do?
- Why is `CustomerRepository` mocked in `CustomerServiceTest`?
- Why does `CustomerControllerTest` use MockMvc?
- Which tests use H2 and why?
