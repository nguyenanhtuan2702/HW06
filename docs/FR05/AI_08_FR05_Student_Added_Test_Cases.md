# AI-08 - FR-05 Student-Added Test Proposals

> **Status update (2026-12-04):** This is a design record written before execution. Its `NOT RUN` / pending statements are historical. All 125 workbook cases were later executed from `postman/HW06_Collection.json` (78 PASS, 47 FAIL, 0 BLOCKED, 0 NOT RUN). Current results are in `test-cases/HW06_Test_Cases.xlsx`, `reports/newman/HW06_Full_Collection_20261203.*` and `docs/report.md` §6; bugs are in `docs/BUG_REPORTS.md`.

The five proposals below were accepted by the student as a batch KEEP decision on 2026-12-03. They remain proposed designs, not executed results.

| ID | Distinct contribution | Review note |
|---|---|---|
| `STU_FR05_001` | Check relevance of every returned name to the submitted fragment | Keep exploratory until matching semantics are confirmed |
| `STU_FR05_002` | Repeat a query after a different query with an unchanged catalog | Checks request-to-request state isolation |
| `STU_FR05_003` | Characterize an encoded quote as ordinary input | Does not prove SEC-05 parameterization |
| `STU_FR05_004` | Compare URL-encoded and equivalent decoded Unicode input | Normalization remains unspecified |
| `STU_FR05_005` | Verify unrelated products are absent from a distinctive match | Requires confirmation of the matching rule |

The proposed cases and rationale are recorded in the `FR05_Product` workbook sheet. Execution remains NOT RUN.

## Reproducible prompt template

> Compare the 35 FR-05 AI cases with the workbook and propose five genuinely distinct student-originated gaps. Explain the gap and oracle limits. Do not mark the proposals executed or attribute authorship to the AI.

