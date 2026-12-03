# AI-07 — FR-07 Human Audit (Batch KEEP Approved)

> **Status update (2026-12-04):** This is a design record written before execution. Its `NOT RUN` / pending statements are historical. All 125 workbook cases were later executed from `postman/HW06_Collection.json` (78 PASS, 47 FAIL, 0 BLOCKED, 0 NOT RUN). Current results are in `test-cases/HW06_Test_Cases.xlsx`, `reports/newman/HW06_Full_Collection_20261203.*` and `docs/report.md` §6; bugs are in `docs/BUG_REPORTS.md`.

- **Assignment:** HW06 — API Testing
- **Feature:** FR-07 — Shopping Cart
- **Review date:** 2026-12-03
- **Input:** `HW06_Test_Cases_FR07_5_Manual_plus_35_AI.xlsx`, AI-01 through AI-06 analysis files, API Specification Section 4, and the cited EShop SRS requirements.
- **Output workbook:** `HW06_Test_Cases_FR07_5_Manual_plus_35_AI_Audited.xlsx`
- **Review status:** AI-assisted audit draft. On 2026-12-03, the student accepted the proposed verdict set as a batch KEEP decision; no individual verdict changes were requested. This is not execution evidence or a claim that every case was individually edited.

## 1. Audit rubric

- **VALID:** The test has a meaningful, distinct objective and usable setup/steps. It is traceable to a stated requirement or is explicitly framed as exploratory. If the oracle is exploratory, it must not be treated as a specification-conformance assertion.
- **INVALID:** The test is technically incorrect, irrelevant to the selected API/SUT, duplicates another case without adding coverage, or asserts behavior contrary to an authoritative source.
- **INCOMPLETE:** The test idea is useful, but a required oracle, setup procedure, source requirement, or execution path is not sufficiently defined.

`Verdict` evaluates the quality/completeness of the test design. `Execution` is separate and records whether the test was run and passed/failed. All 35 AI-generated cases remain `NOT RUN`; no actual result or evidence has been invented.

## 2. Audit summary

| Verdict | Count | Meaning |
|---|---:|---|
| VALID | 26 | Ready as defined functional, authentication, or exploratory test designs, subject to their stated limitations |
| INVALID | 0 | No candidate was wholly unusable or contradicted by the source; some need clarification rather than deletion |
| INCOMPLETE | 9 | Useful idea, but the oracle/setup/cross-layer requirement needs clarification |
| **Total reviewed** | **35** | All AI-generated candidates reviewed |

No case was marked INVALID because every candidate can provide a useful test objective when correctly treated as exploratory or provisional. Cases with missing contractual oracles were marked INCOMPLETE instead of being forced into VALID/INVALID.

## 3. Case-by-case audit

| Test Case ID | Verdict | Human review reasoning / required correction |
|---|---|---|
| TC_FR07_AI_001 | INCOMPLETE | Empty-cart array is observed in Postman, but the API specification does not publish a GET response schema or formal success status. Keep as response characterization until an oracle is approved. |
| TC_FR07_AI_002 | INCOMPLETE | Populated-cart list/object shape is observed, not a documented response contract. Do not assert undocumented object fields as formal conformance requirements. |
| TC_FR07_AI_003 | INCOMPLETE | Field types are inferred from examples/observations. Requiredness, nullability, and formal response types are not specified. |
| TC_FR07_AI_004 | INCOMPLETE | `{"message":"Added to cart"}` was observed, but the formal POST success schema and exact status are not defined in the API specification. |
| TC_FR07_AI_005 | VALID | Distinct authenticated happy-path baseline using an existing product and quantity 1. Exact status/schema remain provisional; verify state with GET. |
| TC_FR07_AI_006 | VALID | Distinct positive-integer quantity case. It tests a meaningful cart operation and verifies resulting quantity; no API maximum is assumed. |
| TC_FR07_AI_007 | VALID | Adds a second existing product. The setup identifies both products and verifies cart state using GET; do not assert item ordering. |
| TC_FR07_AI_008 | VALID | Useful read-after-write check linking the documented POST and GET operations. Record initial state to distinguish pre-existing data. |
| TC_FR07_AI_009 | VALID | Directly tests the explicit Bearer JWT requirement for GET. Exact error status/body should be recorded rather than assumed. |
| TC_FR07_AI_010 | VALID | Distinct malformed Authorization-scheme case; the Bearer scheme is explicitly required. Exact error response remains unspecified. |
| TC_FR07_AI_011 | VALID | Tests an invalid dummy JWT against the valid-token requirement. Do not use real third-party tokens. |
| TC_FR07_AI_012 | INCOMPLETE | The test needs a reproducible way to prepare a controlled expired JWT in this local SUT. Add a safe setup method before execution. |
| TC_FR07_AI_013 | VALID | POST-specific malformed-scheme case, distinct from GET authentication, with a cart-state no-side-effect check. |
| TC_FR07_AI_014 | VALID | POST with invalid dummy JWT; the explicit authentication requirement supports the objective. Verify cart remains unchanged using the legitimate token. |
| TC_FR07_AI_015 | INCOMPLETE | The expired-token objective is reasonable, but the test setup does not provide a reproducible local method to obtain an expired JWT. |
| TC_FR07_AI_016 | INCOMPLETE | User-cart isolation is a useful exploratory security check, but the cited FR-07/API text does not explicitly define per-user isolation. Confirm an authoritative ownership rule before conformance verdicts. |
| TC_FR07_AI_017 | INCOMPLETE | Cross-user mutation check has the same missing ownership/isolation oracle. Retain as exploratory pending requirement confirmation. |
| TC_FR07_AI_018 | VALID | Clear exploratory ID=0 partition with valid authentication and state inspection. The result must be recorded without asserting an undocumented ID range. |
| TC_FR07_AI_019 | VALID | Clear exploratory negative-ID partition. It is distinct from zero and checks whether invalid-looking data is persisted. No normative rejection status is assumed. |
| TC_FR07_AI_020 | VALID | Clear exploratory decimal-ID/type partition. Coercion/rejection behavior is not specified, so actual behavior must be recorded. |
| TC_FR07_AI_021 | VALID | Clear numeric-string ID coercion/type test, distinct from number, null, missing, and decimal cases. No strict-type oracle is assumed. |
| TC_FR07_AI_022 | VALID | Explicit null-ID test is distinct from missing ID. It is a useful exploratory null-handling case. |
| TC_FR07_AI_023 | VALID | Non-existent ID test is useful if ID 999999 is verified absent before execution. Unknown-ID behavior is exploratory because the Cart contract does not state it. |
| TC_FR07_AI_024 | VALID | Empty-string product name is a distinct exploratory partition. Record acceptance/persistence; the contract does not define blank-name validation. |
| TC_FR07_AI_025 | VALID | Null product name is distinct from empty and wrong-type name. The test correctly avoids inventing a rejection status. |
| TC_FR07_AI_026 | VALID | Numeric product name is a useful wrong-type exploratory case. Record reject/coerce/persist behavior; strict typing is not formally specified. |
| TC_FR07_AI_027 | INCOMPLETE | The harmless markup marker is appropriate, but the decisive SEC-04 assertion occurs in the frontend UI. Split/track API persistence and UI-safe-rendering evidence; Postman alone cannot complete the case. |
| TC_FR07_AI_028 | VALID | Zero-price case is a valid exploratory input partition. Compare with catalog price; do not infer a Cart-specific price policy from unrelated product-management rules. |
| TC_FR07_AI_029 | VALID | Negative-price case is a valid exploratory input partition. Do not automatically transfer the product CRUD price rule to the Cart API. |
| TC_FR07_AI_030 | VALID | Numeric-string price is a distinct type/coercion case. Inspect GET response type and record actual behavior. |
| TC_FR07_AI_031 | VALID | Null-price case is distinct from zero, negative, and string price. Nullability and requiredness remain unspecified. |
| TC_FR07_AI_032 | VALID | Fractional quantity tests a useful input partition. FR-06 describes positive integer quantity in the product-detail flow, but the Cart API's server-side validation still needs confirmation. |
| TC_FR07_AI_033 | VALID | Numeric-string quantity is a distinct type/coercion test. Inspect the persisted GET value; do not assume strict API enforcement absent a schema. |
| TC_FR07_AI_034 | VALID | Explicit null quantity is distinct from missing quantity and from zero/negative. The exploratory objective is clear. |
| TC_FR07_AI_035 | VALID | The original value 999,999,999 was unnecessarily extreme for a demo cart. Corrected in the audited workbook to 10,000 for a disposable local cart with cleanup. This is an exploratory stress value, not a documented maximum. |

## 4. Corrections made in the audited workbook

1. Filled the `Verdict` column for all 35 AI-generated cases.
2. Appended a concise human-review rationale to each AI case's `Notes` cell.
3. Kept all 35 AI cases at `Execution = NOT RUN`.
4. Left `Actual Status`, `Actual Result`, and AI-case evidence cells blank until genuine execution.
5. Reduced TC_FR07_AI_035 quantity from `999999999` to `10000`, and clarified the disposable-cart/cleanup precondition. This reduces unnecessary test-data magnitude; it does not create a specification limit.

## 5. Relationship to the five manually executed cases

The workbook retains the five previously executed manual cases: quantity = 0, quantity = -1, duplicate product, missing product ID, and missing quantity.

Important audit note: the AI-06 generation prompt explicitly told the model not to duplicate these five manual cases. Therefore, they are valid student-designed/manual exploratory additions, but their absence from the AI output must not be described as a model failure. To satisfy the assignment's requirement to explain what AI missed, add at least five further student-designed cases that were not excluded by the generation prompt (for example, an SQL-injection-oriented benign input, client-price tampering, missing price, an empty request object, and a malformed top-level JSON shape), after confirming each oracle and scope.

## 6. Student approval and execution status

The student accepted the proposed disposition as a batch. If any later review changes an individual verdict or rationale, update the workbook and record that change. Keep `Execution = NOT RUN` until each candidate is genuinely executed, and do not convert unspecified behavior into a formal requirement.

