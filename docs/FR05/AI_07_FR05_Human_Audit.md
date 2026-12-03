# AI-07 - FR-05 Human Audit Record

- **Workbook sheet:** `FR05_Product`
- **AI candidates reviewed:** 35
- **Proposed verdicts:** 9 VALID, 26 INCOMPLETE, 0 INVALID
- **Student decision:** Accepted the proposed KEEP dispositions as a batch on 2026-12-03; no case-by-case edits were requested.

Each candidate's `Verdict` and `Notes` cells contain its case-level rationale. INCOMPLETE cases remain so where the API contract does not define status codes, schema, search matching semantics, or parameter handling. KEEP means retain the design; it does not mean PASS.

The sheet contains 40 cases in total, including five student-added proposals. At the time of this record, the Newman executions mapped to FR-05 comprise three PASS cases and 37 NOT RUN cases. The separate folder run covers two search requests; it does not execute all 35 candidates.

## Reproducible audit prompt template

> Review each FR-05 candidate against the cited API/SRS requirements. Label it VALID, INVALID, or INCOMPLETE with a case-specific rationale. Keep design verdicts separate from execution results and preserve NEEDS CLARIFICATION where no oracle is documented.

