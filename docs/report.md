# HW06 — API Testing Report

## 1. General Information

- Student ID: 23120184
- Student name: Nguyễn Anh Tuấn
- Course / class: Kiểm thử phần mềm — CQ2023/31
- Public GitHub repository: https://github.com/nguyenanhtuan2702/HW06
- SUT repository: https://github.com/ttbhanh/eshop-sut
- Execution environment: Windows; SUT base URL `http://localhost:3000` (spec default) for Postman Desktop, and `http://localhost:3301` for the isolated Newman runs (a copy of the EShop backend with a fresh seeded database, so the developer's own SUT data is never modified); local Node.js v24.15.0 and Newman v6.2.3. Postman export metadata reports v12.39.4.

## 2. API Selection

| Pool | Feature | FR | HTTP method | Endpoint | Reason for selection |
|---|---|---|---|---|---|
| A | Product Listing / Search | FR-05 | GET | `/api/products` (`search` optional) | Exercises public product listing and name-search behavior. |
| B | Shopping Cart | FR-07 | GET, POST | `/api/cart` | Exercises JWT-protected cart operations and state transitions. |
| C | Category Management | FR-14 | GET, POST, PUT, DELETE | `/api/categories` | Exercises category listing and admin-protected changes. |

**Group check (2026-12-04):** The student confirmed with the group that no other member selected the same API set. The endpoint/method inventory is from API Specification §§3.1, 3.4, and 4.1–4.2. FR-12 supplies the admin-role rule for category writes.

## 3. Test Design and AI Generation

### 3.1 FR-05 — Product Listing / Search
- Specification references: API Specification §3.1; SRS FR-05 (UI requirements must not be presented as API response rules).
- Parameters and domains: Optional `search` keyword; query encoding, case, whitespace, empty results, extra/repeated parameters, and content negotiation are marked exploratory unless clarified.
- AI generation steps/prompts: see `AI_AUDIT.md`
- Generated candidate count: 35; five original proposals. See `docs/FR05/AI_09_FR05_AI_Generated_Test_Cases.md`.
- Student-approved batch verdicts: 9 VALID, 26 INCOMPLETE, 0 INVALID. The INCOMPLETE cases were corrected during the audit by giving each one an explicit, requirement-based oracle (Section 4); execution outcomes are in the workbook.

### 3.2 FR-07 — Shopping Cart
- Specification references: API Specification §§4.1–4.2; SRS FR-02, FR-07, and FR-08; relevant security requirements.
- Parameters and domains: JWT; `id`, `name`, `price`, and `quantity`. Most request-field constraints and response schemas are not formally specified in the API section.
- State transitions / state-dependent behavior: add then read; duplicate product must increase quantity rather than add a row (SRS FR-07); user/session state cases remain exploratory where persistence or ownership is unspecified.
- AI generation steps/prompts: see `AI_AUDIT.md`
- Generated candidate count: 35; five manually originated cases and five additional student proposals (45 workbook rows total). The student accepted the proposed KEEP disposition and verdict set as a batch; execution outcomes are recorded in the workbook.

### 3.3 FR-14 — Category Management
- Specification references: API Specification §3.4; SRS FR-12 and FR-14.
- Parameters and domains: Category `name`; required and non-empty by FR-14. Other validation limits and response schemas are not specified.
- Authorization requirements: category mutations require a valid JWT and admin role under SRS FR-12; exact HTTP status/error body is unspecified.
- AI generation steps/prompts: see `AI_AUDIT.md`
- Generated candidate count: 35; five original proposals. PUT is listed by the API specification but omitted from SRS FR-14; cases that rely on update behavior are marked incomplete pending clarification.
- Student-approved batch verdicts: 18 VALID, 17 INCOMPLETE, 0 INVALID. The INCOMPLETE cases were corrected during the audit by giving each one an explicit oracle (Section 4); execution outcomes are in the workbook.

## 4. Human Audit

For every AI-generated case, the workbook records a `VALID`, `INVALID`, or `INCOMPLETE` classification and rationale. The student accepted the proposed verdict sets as a batch on 2026-12-03; no individual verdict changes were requested. This review approval is separate from execution.

**Correction of INCOMPLETE cases (2026-12-03).** The assignment requires invalid or incomplete cases to be corrected, not only labelled. Every INCOMPLETE case (and every case previously recorded as `BLOCKED` for lack of an oracle) now has an explicit expected result, written in the workbook column *Expected Response / Schema* as "Automated oracle (Newman)" and implemented as assertions in the collection. The original design note is kept beneath it. The oracles were derived as follows:

| Gap in the AI case | Oracle used | Source |
|---|---|---|
| Response shape "not specified" | JSON Schema: product `{id, name, price, description, imageUrl, category_id}`, category `{id, name}`, cart item `{id, name, price, quantity}` | API spec §3.3 body, §3.4, §4.2 body |
| Search matching "needs confirmation" | Every returned product name contains the keyword (case-insensitive); special characters are literal text | SRS FR-05 ("tìm theo tên"), SEC-05 |
| Cart field validation "not specified" | Either a 4xx response or the invalid value is not stored; stored rows must reference a catalog product with catalog name and price | SRS FR-06, FR-07, FR-08, FR-15 |
| Cart ownership "needs clarification" | User B never sees or changes User A's cart rows (IDOR) | SEC-02, assignment §6 (IDOR) |
| Category not-found behavior "not specified" | 404 for a nonexistent ID; no success message | RFC 9110 |
| Category name rules | 4xx for missing, empty, null or whitespace-only name | SRS FR-14 |
| Unsupported method / protocol checks | HEAD: 200 with empty body; PATCH: 4xx and no change; repeated/odd parameters: no 5xx | RFC 9110, API spec method list |

**Student review (2026-12-04):** The student reviewed this oracle table and the 12 bug reports in `docs/BUG_REPORTS.md` and accepted them without changes.

## 5. Original Test Cases

The student accepted all 15 new original-case KEEP recommendations as a batch: five each for FR-05 and FR-14, plus five FR-07 extensions. FR-07 also retains five earlier manually originated cases. Their execution outcomes are recorded in the workbook. Two of them found high-severity bugs that the AI suites missed: STU_FR05_003 (SQL injection, BUG-01) and STU_FR07_001 (client-controlled price, BUG-04).

## 6. Test Execution

- Tool and version: Postman export metadata v12.39.4; local Newman v6.2.3; local Node.js v24.15.0.
- Postman collection: `postman/HW06_Collection.json`. Folder `00 - Smoke Tests` logs in the regular user and the admin; folders `01`–`03` contain **one request per workbook test case** (40 FR-05, 45 FR-07, 40 FR-14). Each request name starts with its Test Case ID, so every workbook row maps to exactly one request in the report.
- Environment: `postman/environments/HW06_Local.postman_environment.json` (private, git-ignored) holds `baseUrl`, `studentId`, `adminEmail`, `adminPassword`; the committed template `local.template.json` has the same keys with empty credentials. Admin credentials are never stored in the collection.
- The collection-level pre-request script reads `studentId`, upserts `X-Student-Id`, and logs its value; helper requests sent from scripts (`pm.sendRequest`) add the same header. The Postman Desktop Console screenshot `evidence/pre-request/X-Student-Id-Console.png` shows the logged `X-Student-Id: 23120184` for each request.
- Test isolation: each FR-07 case registers a fresh user in the folder pre-request, so its cart starts empty; FR-14 write cases create their own disposable categories. The run uses an isolated backend copy with a fresh database at `http://localhost:3301`.
- Current run: `reports/newman/HW06_Full_Collection_20261203.html` (htmlextra, sensitive data skipped), sanitized JSON `HW06_Full_Collection_20261203.json` (request names, URLs without credentials, status codes, assertion results, and per-case PASS/FAIL), and CLI log `HW06_Full_Collection_20261203.log`. Command:

  ```
  newman run postman/HW06_Collection.json -e postman/environments/HW06_Local.postman_environment.json --env-var baseUrl=http://localhost:3301 --reporters cli,json,htmlextra --reporter-htmlextra-skipSensitiveData --reporter-htmlextra-logs
  ```

- Result: 130 collection requests (5 smoke + 125 cases; Newman's request counter shows 337 because it also counts helper requests sent from scripts), 291 assertions, 64 failed assertions, across 47 failing cases. All request URLs use host `localhost:3301`.
- Older reports in `reports/newman/` (`HW06_Newman_All_APIs_*`, `FR05/FR07/FR14_Newman_*`, `FR07_*`, `HW06_Newman_Full_*`) are historical runs of earlier, smaller versions of the collection and are kept for traceability only. The earlier `HW06_Workbook_All_Test_Cases_20261203.*` run was removed because its temporary collection was never committed, so it could not be reproduced from this repository.
- Screenshots: `evidence/FR-07/` holds the student's FR-07 Postman screenshots. `evidence/FR-05/` and `evidence/FR-14/` hold Postman Desktop screenshots of one failing case per FR-05/FR-14 bug (STU_FR05_003, TC_FR05_AI_032, TC_FR14_AI_007, 008, 030, 032, 033): `<CaseID>_Response.png` shows the request and response, `<CaseID>_Tests.png` the test results. They were re-run on 2026-12-03 against the local SUT at `http://localhost:3000` (imported copy of `postman/HW06_Collection.json`) and reproduce the reference-run failures.

| API | Defined | Executed | Passed | Failed | Blocked | Not run | Bugs |
|---|---:|---:|---:|---:|---:|---:|---:|
| FR-05 | 40 | 40 | 36 | 4 | 0 | 0 | 2 |
| FR-07 | 45 | 45 | 19 | 26 | 0 | 0 | 5 |
| FR-14 | 40 | 40 | 23 | 17 | 0 | 0 | 5 |
| **Total** | **125** | **125** | **78** | **47** | **0** | **0** | **12** |

Each workbook status is taken from that case's own request in the current run: PASS when all of its assertions passed, FAIL otherwise. `BLOCKED` is no longer used: in ISTQB terms it means a test could not be executed, and every case was executed.

## 7. Bugs Found

Full reports with steps, expected/actual results, requirement references, and evidence pointers are in `docs/BUG_REPORTS.md`.

| Bug | Title | Severity | Cases |
|---|---|---|---|
| BUG-01 | SQL injection in product search (SEC-05) | High | STU_FR05_003, TC_FR05_AI_017, TC_FR05_AI_018 |
| BUG-02 | `POST /api/products` creates a product without a JWT | High | TC_FR05_AI_032 |
| BUG-03 | Same product added twice creates a second cart row (FR-07) | Medium | TC_FR07_DUPLICATE_001, STU_FR07_003 |
| BUG-04 | Cart stores client-supplied price | High | TC_FR07_AI_028–031, STU_FR07_001, STU_FR07_003, STU_FR07_005 |
| BUG-05 | Cart stores invalid / non-catalog product IDs and names | Medium | TC_FR07_MISSING_ID_001, TC_FR07_AI_018–026 |
| BUG-06 | Cart stores invalid quantities (FR-06) | Medium | TC_FR07_QTY_ZERO_001, TC_FR07_QTY_NEG_001, TC_FR07_MISSING_QTY_001, TC_FR07_AI_032–034 |
| BUG-07 | `Authorization: Token <jwt>` accepted | Low | TC_FR07_AI_010, TC_FR07_AI_013 |
| BUG-08 | Regular user can create/update/delete categories (FR-12, SEC-03) | High | TC_FR14_AI_007, 019, 027, STU_FR14_001, STU_FR14_002 |
| BUG-09 | Missing/empty/null/blank category name accepted (FR-14) | Medium | TC_FR14_AI_008–011, 021, 022 |
| BUG-10 | PUT/DELETE on nonexistent category reports success | Low | TC_FR14_AI_023, 024, 030, 031 |
| BUG-11 | Category delete leaves products with a dangling `category_id` | Medium | TC_FR14_AI_032 |
| BUG-12 | Malformed JSON returns a stack trace | Low | TC_FR14_AI_033 |

Bugs the AI missed: BUG-01 and BUG-04 were found by student-added cases; BUG-02 and BUG-07 were hidden because the AI cases only "recorded" the response, or were marked PASS without checking what was accepted. All 12 bugs are filed as GitHub Issues on the SUT fork: [nguyenanhtuan2702/eshop-sut #204–#215](https://github.com/nguyenanhtuan2702/eshop-sut/issues?q=is%3Aissue%20HW06%20in%3Atitle) (BUG-01 = #204 … BUG-12 = #215). Screenshots of each issue page: `evidence/bugs/`.

## 8. Postman Features Used

| Feature | Where it is used |
|---|---|
| Collection and folders | `HW06_Collection.json`: smoke folder plus one folder per API |
| Environments and variables | `baseUrl`, `studentId`, `token`, `adminToken`, `adminEmail`, `adminPassword`, `expiredToken`; private environment file is git-ignored |
| Collection variable | `sutJwtDemoKey` (the SUT's published demo signing key) used to build an expired JWT |
| Collection-level pre-request script | Adds and logs `X-Student-Id` on every request |
| Folder-level pre-request script | FR-07 folder registers a fresh user (and a second user for `[2 users]` cases) before each case |
| Request-level pre-request scripts | Seed cart rows, create disposable categories/products, build the expired JWT with `CryptoJS` |
| `pm.sendRequest` | Follow-up reads (GET cart, GET categories, GET products) to verify state after a write |
| Test scripts and assertions | `pm.test` / `pm.expect` on status codes, bodies and state |
| JSON Schema validation | `pm.response.to.have.jsonSchema` for product, category and cart-item lists |
| Authorization helpers | Bearer token, `noauth`, and raw `Authorization` header cases |
| Dynamic data | Unique e-mails and names from `Date.now()` / random numbers |
| Newman CLI + htmlextra reporter | Local runs and the GitHub Actions workflow |

Newman execution confirms the script log, and the Desktop Console screenshot `evidence/pre-request/X-Student-Id-Console.png` shows it in Postman. Not used yet: monitors, mock servers, and data-file (CSV/JSON) runs in the Collection Runner.

## 9. CI/CD Integration

GitHub Actions starts the SUT on the runner (`localhost:3000`, SUT pinned to `ttbhanh/eshop-sut@85af3ba`) and runs the regression suite `postman/HW06_CI_Regression.json`: the smoke folder plus the 78 cases that pass; the 47 known-bug cases are excluded and tracked in `docs/BUG_REPORTS.md`.

| Sample | Commit | Run | Result |
|---|---|---|---|
| All passing | `014312c` | [run 47138102110](https://github.com/nguyenanhtuan2702/HW06/actions/runs/47138102110) | Success: 199 assertions, 0 failed |
| One failing case | `884ce8e` (adds TC_FR07_DUPLICATE_001, BUG-03) | [run 47138317711](https://github.com/nguyenanhtuan2702/HW06/actions/runs/47138317711) | Failure: 201 assertions, 1 failed |

Configuration, screenshots, and logs: `CI_CD_REPORT.md`, `evidence/ci/pass/`, `evidence/ci/fail/`.

See `CI_CD_REPORT.md` and `evidence/ci/`.

## 10. Agent Skill — AI-driven API Test Generator

- Design overview: Parse authoritative requirements, derive traceable test candidates, flag unspecified oracles, and record human approval before execution.
- Self-drawn diagram: `agent-skill/diagram.png`
- Pseudocode: `agent-skill/pseudocode.md`
- Demonstration video (YouTube): _link to be added_

## 11. Limitations and Lessons Learned

Key lessons proposed for review: separate requirements from examples and implementation observations; do not claim a security property from an unrelated input probe; use NEEDS CLARIFICATION when the oracle is absent; keep verdicts separate from execution outcomes; and never fabricate runs, screenshots, issues, or AI interactions. A further lesson: an exploratory "record the response" oracle hides real defects. Three of the high-severity bugs (BUG-01, BUG-02, BUG-04) were first recorded as BLOCKED or exploratory, and only surfaced once each case was given an explicit, requirement-based expected result. All 125 cases are now executed with PASS/FAIL results, and both sample GitHub Actions runs are recorded.

## 12. References

- EShop SUT repository and API specification: https://github.com/ttbhanh/eshop-sut
- Course materials: HW06 API Testing assignment PDF supplied by the student.

## 13. Remaining student actions

Done:

- 125/125 cases executed (Section 6); 12 bug reports in `docs/BUG_REPORTS.md`.
- GitHub Issues #204–#215 on `nguyenanhtuan2702/eshop-sut`; the student attached the FR-05/FR-14 Postman screenshots to #204, #205 and #211–#215.
- GitHub Actions passing and failing sample runs, with screenshots (`CI_CD_REPORT.md`).
- AI Critique (`docs/AI_CRITIQUE.md`) and self-assessment in `README.md` (93/100).
- Agent Skill diagram `agent-skill/diagram.png`, drawn by the student in Lucidchart.
- Student information, group-duplication check, and student review of the Section 4 oracles and the 12 bug reports.
- Postman Console screenshot (`evidence/pre-request/`) and FR-05/FR-14 Postman screenshots of the key failing cases (`evidence/FR-05/`, `evidence/FR-14/`).

Still to do:

1. Optional: record the Agent Skill demonstration video and paste its YouTube link in Section 10 (placeholder `_link to be added_`).
2. Commit and push, refresh `docs/commit-log.txt`, export the PDFs, and build the submission ZIP.
