# Day 5 — Implementation and verification notes

## Included work

This project contains the customer search feature and test coverage for the Week 1 Day 5 topics:

- JUnit 5 and assertions
- Mockito stubbing and interaction verification
- Service unit tests
- Controller slice tests with MockMvc
- Repository tests using H2
- Spring Boot integration tests
- Search, sorting and pagination

## Test inventory

| Test class | Layer / Type | Tests run | Failures | Errors | Skipped | Time |
|---|---|---:|---:|---:|---:|---:|
| `CustomerServiceTest` | Service unit tests (Mockito `@Mock` / `@InjectMocks`) | 13 | 0 | 0 | 0 | 0.217 s |
| `CustomerControllerTest` | Controller slice tests (`@WebMvcTest`, `MockMvc`, `@MockitoBean`) | 7 | 0 | 0 | 0 | 1.756 s |
| `CustomerRepositoryTest` | Repository tests against H2 (`@SpringBootTest`, `@Transactional`) | 3 | 0 | 0 | 0 | 1.167 s |
| `CustomerApplicationTests` | End-to-end integration tests (`@SpringBootTest`, `@AutoConfigureMockMvc`, H2) | 64 | 0 | 0 | 0 | 9.945 s |
| **Total** | | **87** | **0** | **0** | **0** | — |

## Verification status

Verified locally from `apps/day-05-junit-mockito/` on **2026-12-28**:

- **Java version:** OpenJDK 21.0.13.1 (Eclipse Temurin, `21.0.13.1+2-LTS`)
- **Maven version:** Apache Maven 3.10.3 (`4234abdc589185140e07bdddc1df8641e20288df`)
- **Command:** `mvn -B clean verify`
- **Tests run:** 87 (0 failures, 0 errors, 0 skipped)
- **Build result:** `BUILD SUCCESS` (total time: `25.402 s`)
- **Packaged artifact:** `target/customer-api-1.0.0-SNAPSHOT.jar` (Spring Boot repackaged JAR; ignored by root `.gitignore`)
- **Non-fatal warnings observed:**
  - OpenJDK VM warning about class data sharing (`Sharing is only supported for boot loader classes because bootstrap classpath has been appended`), expected because `maven-surefire-plugin` attaches `mockito-core` via `-javaagent`.
  - SpringDoc startup warnings noting `/v3/api-docs` and `/swagger-ui.html` are enabled by default.
- **Not executed in this run:** `Day05-Search.postman_collection.json` was inspected for structure/validity (3 requests) but not run against a live server. GitHub Actions workflow `.github/workflows/customer-api.yml` was added with paths updated to `apps/day-05-junit-mockito` and has not been triggered on GitHub yet.

No historical Day 4 test results or evidence were copied into Day 5.

## Remaining learner work

1. Read each test class and explain why it uses a mock, a Spring test slice, or an integration test.
2. Recreate at least one service test and one controller test without copying.
3. Change a search requirement and add a regression test.
4. Complete the "Independent explanation" section in `evidence/day-05-verification-template.md`.
5. Optionally start the API (`mvn spring-boot:run`) and run `Day05-Search.postman_collection.json` in Postman or Newman.
