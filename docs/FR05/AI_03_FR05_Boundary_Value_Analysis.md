# AI-03 - FR-05 Boundary Value Analysis

- **Inputs:** FR-05 endpoint analysis and equivalence partitions
- **Detailed cases:** `test-cases/HW06_Test_Cases.xlsx`, sheet `FR05_Product`

The API specification defines no minimum/maximum query length or result-count boundary. Candidate boundary probes are exploratory and must not be reported as formal conformance limits.

| Candidate boundary | Probe purpose | Oracle |
|---|---|---|
| `search` omitted vs present-empty | Distinguish default listing from empty search | Empty-value behavior not specified |
| One-character vs longer keyword | Observe minimum useful search input | Matching rule not specified |
| Whitespace-only vs trimmed input | Check whitespace handling | Trimming behavior not specified |
| Short vs long keyword | Observe URL/query length handling | No maximum defined |
| Encoded vs decoded Unicode | Check transport/encoding consistency | Normalization not specified |
| Repeated parameter | Observe query parser behavior | Precedence/combination not specified |

## Reproducible prompt template

> Apply Boundary Value Analysis to FR-05 query inputs using only limits stated in the API specification or SRS. Where no numeric or length limit exists, label probes exploratory and state that no formal boundary can be asserted.

