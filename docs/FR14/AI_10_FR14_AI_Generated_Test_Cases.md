# AI-10 — FR-14 Category Management Test Cases

> **Status update (2026-12-04):** This is a design record written before execution. Its `NOT RUN` / pending statements are historical. All 125 workbook cases were later executed from `postman/HW06_Collection.json` (78 PASS, 47 FAIL, 0 BLOCKED, 0 NOT RUN). Current results are in `test-cases/HW06_Test_Cases.xlsx`, `reports/newman/HW06_Full_Collection_20261203.*` and `docs/report.md` §6; bugs are in `docs/BUG_REPORTS.md`.

- **Assignment:** HW06 — API Testing
- **Feature:** FR-14 — Category Management
- **Sources:** EShop API Specification §3.4; EShop SRS FR-12 and FR-14.
- **Workbook:** `test-cases/HW06_Test_Cases.xlsx`, sheet `FR14_Category`
- **Review state:** Proposed audit classifications accepted by the student as a batch KEEP decision on 2026-12-03; no individual verdict edits requested.

## Generation and review summary

The workbook contains 35 AI candidate designs (`TC_FR14_AI_001`–`TC_FR14_AI_035`) and five student-added proposals (`STU_FR14_001`–`STU_FR14_005`). Candidate areas include category listing, create/update/delete, authenticated and role-based access, required-name validation, and state consistency.

| Verdict | AI candidates | Meaning |
|---|---:|---|
| VALID | 18 | A bounded, traceable test objective exists; this is not an execution result. |
| INCOMPLETE | 17 | The objective is useful, but an oracle, setup, or requirement needs clarification. |
| INVALID | 0 | No candidate was discarded as wholly unusable. |
| **Total** | **35** | All AI candidates have a proposed verdict and rationale in the workbook. |

The API specification lists `GET`, `POST`, `PUT`, and `DELETE /api/categories`; the SRS says an admin can add/view/delete categories and that a category name is required and non-empty. SRS FR-12 requires valid JWT authentication and an admin role for data-changing APIs. Exact status codes and response schemas are not documented. The SRS does not explicitly mention updating categories, so PUT test cases remain incomplete pending confirmation that update is in scope. Duplicate-name, whitespace-only, maximum-length, not-found, and delete-with-product behavior are not specified.

## Case-level audit

The `Verdict` and `Notes` columns on every row in `FR14_Category` contain the classification and its case-specific rationale. The student accepted the proposed classifications as a batch; this does not change any oracle caveat. The workbook currently records 8 PASS, 2 FAIL, and 30 NOT RUN cases. The dedicated FR-14 run includes four smoke/setup requests plus the nine category-folder requests (13 requests, 17 assertions, 2 failures). The two failures are the regular-user-JWT PUT and DELETE authorization checks; the remaining candidates are not represented as executed.

## Five original-case proposals

| ID | Distinct contribution | Proposal |
|---|---|---|
| STU_FR14_001 | Try to escalate a regular-user request by adding `role=admin` to the body | KEEP — directly traceable to FR-12; role must come from the JWT. |
| STU_FR14_002 | Add an ownership-like `userId` field while using a regular-user JWT | KEEP — confirms body data cannot grant the required admin role. |
| STU_FR14_003 | Change one category and verify a neighboring category is unchanged | KEEP — checks the update's mutation boundary; confirm PUT scope first. |
| STU_FR14_004 | Send a body ID that conflicts with the path ID | KEEP — useful data-integrity probe; extra-field handling remains unspecified. |
| STU_FR14_005 | Create, read, and delete a disposable category in one lifecycle | KEEP — validates the documented add/view/delete flow and cleanup. |

The student accepted all five KEEP recommendations as a batch. Use disposable data and clean it up only during genuine execution.
