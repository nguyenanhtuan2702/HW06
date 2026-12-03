# AI-02 - FR-05 Equivalence Partitioning

- **Inputs:** AI-01 analysis, API Specification Section 3.1, SRS FR-05
- **Detailed case designs:** `test-cases/HW06_Test_Cases.xlsx`, sheet `FR05_Product`

This is a consolidated design record. The original FR-05 interaction prompts were not retained verbatim; the prompt below is reproducible, not a historical transcript.

## Input partitions

| Dimension | Candidate partitions | Requirement status |
|---|---|---|
| `search` presence | omitted; present | Omission is supported; exact empty-value behavior is unspecified |
| Search result | exact name; partial name; no match | Search by name is explicit; exact matching semantics are not |
| Text value | ordinary text; case variation; leading/trailing whitespace; Unicode | Exploratory |
| Query encoding | URL-encoded value; equivalent decoded value | Exploratory |
| Query structure | empty string; repeated `search`; unrelated parameter | Exploratory |
| Search operators | punctuation or wildcard-like characters | Exploratory; do not infer database-security behavior |

The workbook contains 35 AI candidate designs. It also contains five separately identified student proposals. A partition is not itself a confirmed expected-result oracle.

## Reproducible prompt template

> For the FR-05 `search` query parameter, identify equivalence partitions for presence, matching outcome, text encoding, and malformed or repeated parameters. Label each partition EXPLICIT or EXPLORATORY / NEEDS CLARIFICATION. Avoid asserting undocumented matching semantics.

