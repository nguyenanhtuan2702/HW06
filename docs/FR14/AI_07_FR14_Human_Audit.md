# AI-07 - FR-14 Human Audit Record

> **Status update (2026-12-04):** This is a design record written before execution. Its `NOT RUN` / pending statements are historical. All 125 workbook cases were later executed from `postman/HW06_Collection.json` (78 PASS, 47 FAIL, 0 BLOCKED, 0 NOT RUN). Current results are in `test-cases/HW06_Test_Cases.xlsx`, `reports/newman/HW06_Full_Collection_20261203.*` and `docs/report.md` §6; bugs are in `docs/BUG_REPORTS.md`.

- **Workbook sheet:** `FR14_Category`
- **AI candidates reviewed:** 35
- **Proposed verdicts:** 18 VALID, 17 INCOMPLETE, 0 INVALID
- **Student decision:** Accepted the proposed KEEP dispositions as a batch on 2026-12-03; no case-by-case edits were requested.

Each row's `Verdict` and `Notes` cells contain its rationale. Cases needing clarification remain incomplete where the response contract, category-name limits, not-found behavior, or PUT scope is undefined. KEEP is not an execution result.

The sheet contains 40 cases, including five student-added proposals. Current recorded workbook execution: 8 PASS, 2 FAIL, and 30 NOT RUN. The two failures are the regular-user-JWT PUT and DELETE checks; each returned HTTP 200 rather than being blocked by the admin-only rule. The per-feature Newman report includes setup smoke requests, for 13 requests and 17 assertions total.

## Reproducible audit prompt template

> Review each FR-14 candidate against the API specification and SRS. Assign VALID, INVALID, or INCOMPLETE with a case-specific rationale. Preserve PUT-scope and response-oracle gaps; keep human design verdict separate from actual execution status.

