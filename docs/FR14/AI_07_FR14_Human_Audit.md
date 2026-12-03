# AI-07 - FR-14 Human Audit Record

- **Workbook sheet:** `FR14_Category`
- **AI candidates reviewed:** 35
- **Proposed verdicts:** 18 VALID, 17 INCOMPLETE, 0 INVALID
- **Student decision:** Accepted the proposed KEEP dispositions as a batch on 2026-12-03; no case-by-case edits were requested.

Each row's `Verdict` and `Notes` cells contain its rationale. Cases needing clarification remain incomplete where the response contract, category-name limits, not-found behavior, or PUT scope is undefined. KEEP is not an execution result.

The sheet contains 40 cases, including five student-added proposals. Current recorded workbook execution: 8 PASS, 2 FAIL, and 30 NOT RUN. The two failures are the regular-user-JWT PUT and DELETE checks; each returned HTTP 200 rather than being blocked by the admin-only rule. The per-feature Newman report includes setup smoke requests, for 13 requests and 17 assertions total.

## Reproducible audit prompt template

> Review each FR-14 candidate against the API specification and SRS. Assign VALID, INVALID, or INCOMPLETE with a case-specific rationale. Preserve PUT-scope and response-oracle gaps; keep human design verdict separate from actual execution status.

