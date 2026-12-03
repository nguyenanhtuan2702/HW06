# AI-09 — FR-05 Product Listing / Search Test Cases

> **Status update (2026-12-04):** This is a design record written before execution. Its `NOT RUN` / pending statements are historical. All 125 workbook cases were later executed from `postman/HW06_Collection.json` (78 PASS, 47 FAIL, 0 BLOCKED, 0 NOT RUN). Current results are in `test-cases/HW06_Test_Cases.xlsx`, `reports/newman/HW06_Full_Collection_20261203.*` and `docs/report.md` §6; bugs are in `docs/BUG_REPORTS.md`.

- **Assignment:** HW06 — API Testing
- **Feature:** FR-05 — Product Listing / Search
- **Sources:** EShop API Specification §3.1; EShop SRS FR-05; implementation observations were used only to understand the selected route, not as requirements.
- **Workbook:** `test-cases/HW06_Test_Cases.xlsx`, sheet `FR05_Product`
- **Review state:** Proposed audit classifications accepted by the student as a batch KEEP decision on 2026-12-03; no individual verdict edits requested.

## Generation and review summary

The workbook contains 35 AI candidate designs (`TC_FR05_AI_001`–`TC_FR05_AI_035`) and five student-added proposals (`STU_FR05_001`–`STU_FR05_005`). Candidate areas include listing baseline, name queries, URL/Unicode encoding, query parameter boundaries, content negotiation, and read-only consistency.

| Verdict | AI candidates | Meaning |
|---|---:|---|
| VALID | 9 | A bounded, traceable test objective exists; this is not an execution result. |
| INCOMPLETE | 26 | The objective is useful, but matching semantics, response contract, or setup needs clarification. |
| INVALID | 0 | No candidate was discarded as wholly unusable. |
| **Total** | **35** | All AI candidates have a proposed verdict and rationale in the workbook. |

The API specification says `GET /api/products` lists products and accepts optional `search` to search by product name. It does not define status codes, response schema, case sensitivity, whitespace normalization, wildcard rules, pagination, sorting, or behavior for malformed/repeated parameters. Accordingly, these cases do not assert undocumented behavior. UI-only requirements such as safe rendering cannot be proven by an API response.

## Case-level audit

The `Verdict` and `Notes` columns on every row in `FR05_Product` contain the classification and its case-specific rationale. The student accepted the proposed classifications as a batch; this does not change any oracle caveat. The workbook currently records 3 PASS and 37 NOT RUN cases. The dedicated FR-05 folder run covers two search requests (3 assertions, 0 failures); the baseline listing case was exercised in the all-APIs run. The remaining candidates are not represented as executed.

## Five original-case proposals

| ID | Distinct contribution | Proposal |
|---|---|---|
| STU_FR05_001 | Validate relevance of each returned name against the submitted fragment | KEEP — retain as exploratory until matching semantics are confirmed. |
| STU_FR05_002 | Compare results before and after a different query | KEEP — checks request-to-request state isolation with an unchanged catalog. |
| STU_FR05_003 | Characterize an encoded quote without claiming a SQL-security result | KEEP — exploratory only; one input cannot establish parameterized-query protection. |
| STU_FR05_004 | Compare URL-encoded and equivalent decoded Unicode input | KEEP — useful encoding check; normalization behavior needs clarification. |
| STU_FR05_005 | Check irrelevant products are absent from a distinctive match | KEEP — useful negative assertion, pending approval of the search matching rule. |

The student accepted all five KEEP recommendations as a batch. Their execution remains pending.
