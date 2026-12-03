# AI-04 - FR-05 Security Testing

- **Sources:** SRS FR-05, SEC-04, SEC-05; API Specification Section 3.1
- **Collection:** `postman/HW06_Collection.json`

| Requirement | FR-05 relevance | Verification boundary |
|---|---|---|
| SEC-04: safely render user input | Search text is user-controlled | Requires UI verification; an API response cannot establish safe rendering |
| SEC-05: parameterized queries | Search reaches a data lookup | Requires source/configuration review for confirmation; a single black-box value is insufficient |
| SEC-02 / SEC-03 | Public product listing is not specified as a protected/admin operation | Do not impose an authentication or role oracle without a requirement |

Search probes should be harmless and read-only. Do not claim SQL-injection resistance from a response-only check. No destructive operation is part of this API selection.

## Reproducible prompt template

> Map SEC-01 through SEC-07 to FR-05. Distinguish directly applicable, UI-only, source-inspection, and not-applicable checks. Suggest safe, non-destructive test objectives without claiming that a black-box request proves parameterized SQL or safe rendering.

