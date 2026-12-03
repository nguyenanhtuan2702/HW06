# AI-08 - FR-14 Student-Added Test Proposals

> **Status update (2026-12-04):** This is a design record written before execution. Its `NOT RUN` / pending statements are historical. All 125 workbook cases were later executed from `postman/HW06_Collection.json` (78 PASS, 47 FAIL, 0 BLOCKED, 0 NOT RUN). Current results are in `test-cases/HW06_Test_Cases.xlsx`, `reports/newman/HW06_Full_Collection_20261203.*` and `docs/report.md` §6; bugs are in `docs/BUG_REPORTS.md`.

The student accepted these five proposed KEEP dispositions as a batch on 2026-12-03. They remain NOT RUN unless the workbook records an execution.

| ID | Distinct contribution | Review note |
|---|---|---|
| `STU_FR14_001` | Add `role=admin` to a regular-user request body | Checks that authorization comes from the JWT |
| `STU_FR14_002` | Add an ownership-like `userId` while using a regular-user JWT | Checks an extra client field cannot grant admin access |
| `STU_FR14_003` | Update one category and verify a neighboring category is unchanged | Confirm PUT is in scope before using as conformance |
| `STU_FR14_004` | Send a body ID conflicting with the path ID | Extra-field handling needs clarification |
| `STU_FR14_005` | Create, read, and delete a disposable category lifecycle | Requires an authorized admin test environment and cleanup |

Full preconditions, request details, and rationales remain in the `FR14_Category` workbook sheet. Do not put an admin password or JWT in the collection or reports.

## Reproducible prompt template

> Compare the 35 FR-14 AI cases and five manual cases with the workbook. Propose five additional test objectives that target genuine gaps, explain why the AI suite missed them, and preserve authorization and oracle caveats. Do not claim execution or student authorship for the AI.

