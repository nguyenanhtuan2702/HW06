# AI-06 - FR-14 AI-Generated Test Cases

- **Cases:** `TC_FR14_AI_001` through `TC_FR14_AI_035`
- **Full row-level designs:** `test-cases/HW06_Test_Cases.xlsx`, sheet `FR14_Category`
- **Summary and audit notes:** `AI_10_FR14_AI_Generated_Test_Cases.md`

The workbook is the authoritative case-level record. Coverage includes listing, create/update/delete, JWT and role checks, category-name validation, path IDs, and state consistency. PUT-specific cases remain incomplete where the SRS does not establish update as part of FR-14. The exact status/schema oracle is not invented.

## Reproducible prompt template

> Generate exactly 35 distinct FR-14 API test designs using API Specification Section 3.4 and SRS FR-12/FR-14. Cover every endpoint, category-name partitions, authorization, state transitions, and response-schema candidates. For each case record ID, preconditions, method, endpoint, headers/body, expected result, technique, and specification caveats. Do not invent status codes or execution results.

This is a reproducible template, not a verbatim transcript of the historical generation interaction.

