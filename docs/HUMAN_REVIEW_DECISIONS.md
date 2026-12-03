# Proposed Human Review Decisions

> **Status update (2026-12-04):** This is a design record written before execution. Its `NOT RUN` / pending statements are historical. All 125 workbook cases were later executed from `postman/HW06_Collection.json` (78 PASS, 47 FAIL, 0 BLOCKED, 0 NOT RUN). Current results are in `test-cases/HW06_Test_Cases.xlsx`, `reports/newman/HW06_Full_Collection_20261203.*` and `docs/report.md` §6; bugs are in `docs/BUG_REPORTS.md`.

**Decision recorded:** The student selected “Giữ hết đề xuất” in the conversation on 2026-12-03. This is a batch KEEP decision for the recommendations below; no individual case-by-case edits were requested. KEEP does not mean a test passed or that an incomplete oracle is now specified. All new cases remain `NOT RUN`.

## Student-added test cases — accepted decision: KEEP

| Test case | Decision | Reason / caveat |
|---|---|---|
| STU_FR07_001 — client price differs from catalog | KEEP | Tests a distinct data-integrity gap; exact cart price-validation rule needs clarification. |
| STU_FR07_002 — client-supplied User ID / ownership spoofing | KEEP | Corrected case tests the JWT/body trust boundary; extra-field behavior and exact response remain unspecified. |
| STU_FR07_003 — repeated ID with conflicting metadata | KEEP | Extends the documented duplicate-product quantity rule with a distinct multi-request consistency condition. |
| STU_FR07_004 — logout and re-login | KEEP | Tests identity/session state across tokens; do not restart the backend, and persistence beyond process lifetime is unspecified. |
| STU_FR07_005 — omitted price | KEEP | Missing property is distinct from the existing explicit-null case; requiredness needs clarification. |
| STU_FR05_001 — match relevance | KEEP | Useful search-oracle check; approve the exact matching rule first. |
| STU_FR05_002 — intervening-query repeatability | KEEP | Checks state isolation across searches with an unchanged catalog. |
| STU_FR05_003 — encoded quote characterization | KEEP | Exploratory only; it does not prove SQL injection resistance or parameterized queries. |
| STU_FR05_004 — encoded/decoded Unicode equivalence | KEEP | Useful encoding check; normalization semantics need clarification. |
| STU_FR05_005 — irrelevant products absent | KEEP | Useful negative assertion, pending the search matching rule. |
| STU_FR14_001 — body `role=admin` with user JWT | KEEP | Directly exercises FR-12: the authorization role must come from the JWT. |
| STU_FR14_002 — extra `userId` with user JWT | KEEP | Checks that an unrelated client field cannot grant admin access. |
| STU_FR14_003 — update one category and verify neighbor | KEEP | Checks mutation scope; confirm PUT behavior is in scope before using it as a conformance test. |
| STU_FR14_004 — conflicting path/body IDs | KEEP | Useful integrity probe; handling of the extra body ID is unspecified. |
| STU_FR14_005 — create/read/delete lifecycle | KEEP | Covers documented add/view/delete behavior and test-data cleanup. |

## AI-generated audit verdicts — proposed disposition

| Feature | Accepted verdicts | Decision |
|---|---|---|
| FR-05 | 9 VALID, 26 INCOMPLETE | KEEP accepted as a batch; preserve INCOMPLETE for unspecified response, matching, or protocol behavior. |
| FR-07 | 26 VALID, 9 INCOMPLETE (AI-07 draft) | KEEP accepted as a batch; no individual verdict/rationale edits were requested. |
| FR-14 | 18 VALID, 17 INCOMPLETE | KEEP accepted as a batch; keep PUT cases incomplete until update scope is confirmed. |

`VALID / INVALID / INCOMPLETE` rates test-design quality, not execution outcome. Required student-only checks remain: group API uniqueness, identity/class/repository URL, final critique wording, and the self-drawn Agent Skill diagram.
