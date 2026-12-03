# AI-05 - FR-05 Response Schema Validation

- **Source:** API Specification Section 3.1
- **Observed run:** `reports/newman/FR05_Newman_20261203.html`
- **Sanitized summary:** `reports/newman/FR05_Newman_20261203.json`

The API specification does not publish an OpenAPI/JSON Schema response contract or exact status codes for `GET /api/products`. The collection checks JSON and selected listing/search behavior, but observed response shapes are not normative requirements.

| Check | Status |
|---|---|
| Valid JSON response | Executed in the FR-05 folder |
| Search by existing exact product name | Executed; one matching product observed |
| Search with no matching keyword | Executed; empty array observed |
| Formal response fields/types/requiredness | Not specified by the API source |
| UI loading/empty-state/rendering | Not verifiable through these API requests |

## Reproducible prompt template

> Compare the FR-05 API specification with the candidate product-list response assertions. Identify which schema properties are explicit, merely observed, or unspecified. Do not turn an observed array or object into a normative schema.

