# AI-03 - FR-14 Boundary Value Analysis

- **Inputs:** FR-14 specification analysis and equivalence partitions
- **Detailed cases:** `test-cases/HW06_Test_Cases.xlsx`, sheet `FR14_Category`

| Candidate boundary | Probe purpose | Oracle |
|---|---|---|
| Name omitted vs empty | Check the documented required/non-empty rule | Invalid name should not be accepted; exact status/body unspecified |
| Empty vs one visible character | Explore the smallest non-empty value | Minimum beyond non-empty is not specified |
| Whitespace-only name | Check whether whitespace counts as empty | Trimming policy unspecified |
| Short vs long name | Explore length handling | No maximum length specified |
| Existing vs nonexistent ID | Check target selection and not-found handling | Exact behavior/status unspecified |
| ID zero/negative/non-integer | Explore route parsing | Numeric range/type constraints unspecified |

Do not label candidate values as formal upper/lower bounds where the sources provide no limit.

## Reproducible prompt template

> Apply Boundary Value Analysis to category name and path ID. Use only explicit limits from FR-12/FR-14. Mark whitespace, maximum length, and ID-range probes as exploratory where no limit is documented.

