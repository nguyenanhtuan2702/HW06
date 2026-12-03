# AI-06 - FR-05 AI-Generated Test Cases

- **Cases:** `TC_FR05_AI_001` through `TC_FR05_AI_035`
- **Full row-level designs:** `test-cases/HW06_Test_Cases.xlsx`, sheet `FR05_Product`
- **Summary and audit notes:** `AI_09_FR05_AI_Generated_Test_Cases.md`

The workbook is the authoritative case-level record, including preconditions, request details, expected-result caveats, technique, verdict, execution, and notes. Coverage includes baseline listing, exact/partial/no-match search, encoding and Unicode, query boundaries, response characterization, and repeatability. Ambiguous matching and response-contract behavior remain marked incomplete or exploratory.

## Reproducible prompt template

> Generate exactly 35 distinct FR-05 API test designs from API Specification Section 3.1 and SRS FR-05. Cover the optional `search` parameter, input partitions, exploratory boundaries, security-relevant limits, and response-schema candidates. For every case provide an ID, preconditions, method, endpoint, headers, query, expected result, technique, and caveats. Do not invent a status, schema, matching rule, or execution result. Keep UI-only checks separate from API checks.

This prompt is retained as a reproducible template, not a verbatim transcript of the historical generation interaction.

