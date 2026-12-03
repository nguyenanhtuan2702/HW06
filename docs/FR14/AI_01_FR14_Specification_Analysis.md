# AI-01 - FR-14 API Specification Analysis

- **Feature:** Category management
- **API source:** `D:\eshop-sut\api_specification.md`, Section 3.4
- **SRS source:** `D:\eshop-sut\README.md`, FR-12, FR-14, SEC-02, SEC-03, SEC-05
- **Workbook:** `test-cases/HW06_Test_Cases.xlsx`, sheet `FR14_Category`

This consolidated analysis was prepared from the cited sources and existing workbook. Original FR-14 interaction prompts were not retained verbatim; the prompt below is a reproducible template.

| Method | Endpoint | Source status |
|---|---|---|
| GET | `/api/categories` | Listed by API specification; SRS permits viewing |
| POST | `/api/categories` | Listed with body example `{"name":"..."}` |
| PUT | `/api/categories/:id` | Listed by API specification; update scope is not explicit in SRS FR-14 |
| DELETE | `/api/categories/:id` | Listed by API specification; SRS permits deletion |

FR-14 says category names are required and non-empty. FR-12 requires valid JWT authentication and an admin role for data-changing APIs. Exact status codes and response schemas are not defined. PUT cases remain incomplete pending confirmation of its assignment scope.

## Reproducible prompt template

> Analyze API Specification Section 3.4 and SRS FR-12/FR-14. Separate endpoint facts, documented business rules, authorization rules, examples, and gaps. Do not invent status codes, response schemas, duplicate-name rules, or PUT scope.

