# AI-02 - FR-14 Equivalence Partitioning

- **Inputs:** AI-01 analysis, API Specification Section 3.4, SRS FR-12/FR-14
- **Detailed case designs:** `test-cases/HW06_Test_Cases.xlsx`, sheet `FR14_Category`

The partitions below are design candidates; the workbook contains the 35 AI cases with case-level rationale.

| Dimension | Candidate partitions | Requirement status |
|---|---|---|
| Category name | omitted; empty; non-empty; whitespace-only; duplicate; long | Required/non-empty is explicit; remaining policies need clarification |
| Category ID | existing; nonexistent; zero; negative; non-integer/string | Path ID handling is not specified |
| Authentication | no token; malformed/invalid token; valid user JWT; valid admin JWT | Valid JWT and admin role for writes are explicit; exact error codes are not |
| HTTP operation | GET; POST; PUT; DELETE | Routes are listed; PUT scope is not explicit in SRS FR-14 |
| Extra request fields | role/userId/body ID conflicts with path | Extra-field handling is unspecified; it must not grant authorization |

## Reproducible prompt template

> Derive equivalence partitions for FR-14 category name, path ID, HTTP operation, and JWT role. Mark explicit versus exploratory classes and do not assume a validation response or update policy absent from the source.

