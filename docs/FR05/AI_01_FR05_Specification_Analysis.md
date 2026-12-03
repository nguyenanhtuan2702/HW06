# AI-01 - FR-05 API Specification Analysis

- **Feature:** Product listing and search
- **API source:** `D:\eshop-sut\api_specification.md`, Section 3.1
- **SRS source:** `D:\eshop-sut\README.md`, FR-05 and SEC-04/SEC-05
- **Workbook:** `test-cases/HW06_Test_Cases.xlsx`, sheet `FR05_Product`

This consolidated analysis was prepared from the cited sources and the existing workbook. The original FR-05 interaction prompts were not retained verbatim; any prompt below is a reproducible template, not a historical transcript.

## Endpoint contract

| Method | Endpoint | Explicitly stated |
|---|---|---|
| GET | `/api/products` | Returns the product listing |
| GET | `/api/products?search=keyword` | Optional keyword searches product names |

The API section does not define an exact status code, response schema, pagination, sorting, case sensitivity, whitespace normalization, wildcard handling, or behavior for empty/repeated query parameters.

## Requirement boundary

FR-05 also describes UI behavior: safely displaying the search term, loading feedback, an empty state, product cards, and one page-level `h1`. Those requirements cannot be verified solely by a response from this API. SEC-04 requires safe UI rendering; SEC-05 requires parameterized database queries. Black-box search behavior alone cannot prove either property.

## Reproducible prompt template

> Analyze only the FR-05 product-listing/search portion of the API specification and SRS. Separate explicit API behavior, UI-only requirements, examples, and unspecified behavior. Identify endpoint, parameters, security relevance, response-contract gaps, and test-design implications. Do not invent status codes, schema fields, matching rules, or validation limits.

