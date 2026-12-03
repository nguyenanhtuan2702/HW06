# AI-05 - FR-14 Response Schema Validation

- **Source:** API Specification Section 3.4
- **Observed run:** `reports/newman/FR14_Newman_20261203.html`
- **Sanitized summary:** `reports/newman/FR14_Newman_20261203.json`

The API specification lists category routes and gives a POST body example, but does not publish response schemas or exact status codes. The Newman assertions verify selected observed behavior, not a normative response schema.

| Check | Status |
|---|---|
| Category listing is valid JSON and an array | Executed |
| Missing/malformed JWT behavior | Executed; actual codes recorded in report |
| Regular-user JWT on PUT/DELETE | Executed; both returned HTTP 200 |
| Formal GET/POST/PUT/DELETE response fields/types | Not specified |
| Positive admin CRUD lifecycle | Not run; no admin credential is stored in the collection |

## Reproducible prompt template

> Compare FR-14 API documentation with observed category responses. Identify which response properties are explicit, observed, or unspecified. Do not treat an observed response as the formal schema and do not add admin credentials.

