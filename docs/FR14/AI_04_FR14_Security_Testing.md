# AI-04 - FR-14 Security Testing

- **Sources:** SRS FR-12, FR-14, SEC-02, SEC-03, SEC-05; API Specification Section 3.4
- **Collection:** `postman/HW06_Collection.json`

| Requirement | FR-14 relevance | Verification boundary |
|---|---|---|
| SEC-02: valid JWT | All category writes | Collection checks missing, malformed, and regular-user tokens; exact failure code is not specified |
| SEC-03: admin role in token | POST/PUT/DELETE | User JWT must not gain admin rights from request-body fields |
| SEC-05: parameterized queries | Category writes may query the database | Requires source review; a request-only probe is not proof |
| FR-14 name rule | POST category | Required and non-empty; other validation limits unspecified |

The Newman role checks targeted a high nonexistent category ID. PUT and DELETE returned HTTP 200 with a regular-user JWT, contrary to the FR-12 role boundary; no seeded category was changed. The API specification does not define the exact denial status, so the status-code assertion is a test convention, while the access-control result is the substantive concern.

## Reproducible prompt template

> Map FR-12, FR-14, SEC-02, SEC-03, and SEC-05 to safe category API checks. Distinguish authentication from role authorization, avoid state-changing admin requests without authorization, and do not claim source-level SQL safety from a black-box response.

