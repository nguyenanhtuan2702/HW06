
---
name: api-test-generator
description: Generate traceable API test cases from the EShop API specification for the HW06 assignment. Use when analyzing an API, creating test cases, or reviewing API test coverage.
---

# API Test Generator

## Objective

Generate structured, requirement-based API test cases from the EShop API specification.

Use the existing HW06 project documents and the SUT API specification as sources.

## Workflow

1. Locate and read the official API specification.
2. Identify the selected API, endpoint, method, parameters, request schema, response schema, and security requirements.
3. Identify applicable SRS requirements.
4. Label each source fact as:
   - REQUIREMENT
   - EXAMPLE
   - IMPLEMENTATION_OBSERVATION
   - UNSPECIFIED
5. Generate test cases using separate techniques:
   - Equivalence Partitioning
   - Boundary Value Analysis
   - State Transition Testing
   - Security Testing
   - Response Schema Validation
6. Check for duplicate or overlapping existing test cases.
7. Give every test case a traceable source reference.
8. Define a concrete expected result and explain its oracle source.
9. Mark uncertain cases as INCOMPLETE or exploratory.
10. Never invent requirements or expected HTTP status codes.

## Output format

Each test case must contain:

- Test Case ID
- API and endpoint
- Test objective
- Test category
- Preconditions
- Request method and URL
- Headers
- Request body or query parameters
- Expected result
- Oracle source
- Review status

Default review status: PENDING_HUMAN_REVIEW.

When generating a complete API test suite, target at least 35 cases and cover all applicable testing techniques.

When the user requests a smaller demonstration batch, honor the requested number and clearly label it as demonstration output rather than the final test suite.

## Safety and project integrity

- Do not modify the shared EShop SUT repository.
- Do not change the existing Postman collection or Excel workbook unless explicitly requested.
- Never include real passwords, JWT tokens, or credentials in outputs.
- Do not fabricate test execution results.
- Do not claim that a test passed unless it has actually been executed.
- Never mark human review as completed automatically.

## Output location

For demonstration requests, save generated cases under:

agent-skill/demo-output/

For full assignment generation, follow the existing project documentation and preserve current files.
