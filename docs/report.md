# HW06 — API Testing Report (Work in Progress)

## 1. General Information

- Student ID: 23120184
- Student name: **Student to complete**
- Course / class: **Student to complete**
- Public GitHub repository: **Student to add after publication**
- SUT repository: https://github.com/ttbhanh/eshop-sut
- Execution environment: Windows; local SUT base URL `http://localhost:3000`; local Node.js v24.15.0 and Newman v6.2.3. Postman export metadata reports v12.39.4.

## 2. API Selection

| Pool | Feature | FR | HTTP method | Endpoint | Reason for selection |
|---|---|---|---|---|---|
| A | Product Listing / Search | FR-05 | GET | `/api/products` (`search` optional) | Exercises public product listing and name-search behavior. |
| B | Shopping Cart | FR-07 | GET, POST | `/api/cart` | Exercises JWT-protected cart operations and state transitions. |
| C | Category Management | FR-14 | GET, POST, PUT, DELETE | `/api/categories` | Exercises category listing and admin-protected changes. |

**Pending student check:** Confirm the selected API set is not duplicated by another group member. The endpoint/method inventory is from API Specification §§3.1, 3.4, and 4.1–4.2. FR-12 supplies the admin-role rule for category writes.

## 3. Test Design and AI Generation

### 3.1 FR-05 — Product Listing / Search
- Specification references: API Specification §3.1; SRS FR-05 (UI requirements must not be presented as API response rules).
- Parameters and domains: Optional `search` keyword; query encoding, case, whitespace, empty results, extra/repeated parameters, and content negotiation are marked exploratory unless clarified.
- AI generation steps/prompts: see `AI_AUDIT.md`
- Generated candidate count: 35; five original proposals. See `docs/FR05/AI_09_FR05_AI_Generated_Test_Cases.md`.
- Student-approved batch verdicts: 9 VALID, 26 INCOMPLETE, 0 INVALID. Execution outcomes are recorded in the workbook; cases without a clear oracle are `BLOCKED`.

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
- Student-approved batch verdicts: 18 VALID, 17 INCOMPLETE, 0 INVALID. Execution outcomes are recorded in the workbook; cases without a clear oracle are `BLOCKED`.

## 4. Human Audit

For every AI-generated case, the workbook records a `VALID`, `INVALID`, or `INCOMPLETE` classification and rationale. The student accepted the proposed verdict sets as a batch on 2026-12-03; no individual verdict changes were requested. This review approval is separate from execution.

## 5. Original Test Cases

The student accepted all 15 new original-case KEEP recommendations as a batch: five each for FR-05 and FR-14, plus five FR-07 extensions. FR-07 also retains five earlier manually originated cases. Their execution outcomes are recorded in the workbook; cases without a sufficiently clear oracle are marked `BLOCKED`.

## 6. Test Execution

- Tool and version: Postman export metadata v12.39.4; local Newman v6.2.3; local Node.js v24.15.0.
- Postman collection path: `postman/HW06_Collection.json`
- Environment: `postman/environments/HW06_Local.postman_environment.json` (local URL and student ID; token blank).
- The collection-level pre-request script reads `studentId`, upserts `X-Student-Id`, and logs its value. Newman executed it for all 25 requests; the saved run log confirms `23120184`. The updated collection was imported into Postman Desktop as `HW06 - API Testing Copy` to preserve the existing collection; the FR-05 and FR-14 folders are visible in the copy. Capturing a genuine Postman Console screenshot showing an executed request remains **PENDING_HUMAN** at `evidence/pre-request/X-Student-Id-Console.png`.
- The FR-07 evidence folder contains existing screenshots. FR-05 and FR-14 evidence folders are present but contain no screenshots yet; local HTML/log reports are not screenshots. The available Computer Use interface can inspect the desktop but cannot save a genuine capture to the repository evidence path, so those images remain **PENDING_HUMAN**.
- The collection has dedicated folders for FR-05 product search and FR-14 category listing/authentication checks, in addition to the FR-07 suite. The FR-14 regular-user authorization checks depend on the user JWT set by the earlier smoke-login request; run the full collection in order.
- Newman command used by CI: see `.github/workflows/api-tests.yml`. Earlier all-API collection artifacts: `reports/newman/HW06_Newman_All_APIs_20261203.html`, sanitized JSON `reports/newman/HW06_Newman_All_APIs_20261203.json`, and CLI/console log `reports/newman/HW06_Newman_All_APIs_20261203.log`.
- The earlier all-API collection run against an isolated SUT: 25 requests, 33 assertions, 3 failed. The failures are the two FR-14 regular-user role checks and the FR-07 duplicate-product merge check. These reports are historical and are superseded for workbook execution status by the full workbook run below. They are local artifacts, not GitHub Actions evidence.
- Dedicated local runs are also available: FR-05 search folder — 2 requests / 3 assertions / 0 failures; FR-07 folders plus smoke/setup — 14 requests / 21 assertions / 1 duplicate-product failure; FR-14 folder plus smoke/setup — 13 requests / 17 assertions / 2 regular-user role-boundary failures. Each has HTML, sanitized JSON, and CLI log files under `reports/newman/FR05_Newman_20261203.*`, `FR07_Newman_20261203.*`, and `FR14_Newman_20261203.*`. The FR-05 dedicated folder run does not include the baseline listing smoke request; that case is represented in the all-APIs run.
- The collection does not store admin credentials. The separate workbook run used a temporary collection/environment and isolated SUT copy; no credentials or tokens were committed or included in the sanitized report.
- The latest full workbook run is recorded in `reports/newman/HW06_Workbook_All_Test_Cases_20261203.html`, sanitized JSON, and CLI log. It attempted the 105 cases previously marked `NOT RUN`: 139 requests, 104 assertions, 11 failed assertions. The run used an isolated SUT copy and did not modify the source SUT database. The sanitized JSON contains request names, status codes, assertion outcomes, and aggregate statistics, but no headers, bodies, or environment values. The saved reports are local execution evidence, not GitHub Actions evidence.
- Earlier `FR07_Newman_Isolated_*`, `FR07_Smoke_Report.html`, `FR07_State_Transition_Report.html`, and `HW06_Newman_Full_20261203.*` are historical runs, superseded by the later all-API and full-workbook reports.
- The full workbook run includes sequence/setup requests that are not separate workbook cases. Workbook execution status preserves earlier recorded results and adds the run outcomes; it is not a one-to-one count of Newman assertions.

| API | Defined | Executed | Passed | Failed | Blocked | Not run |
|---|---:|---:|---:|---:|---:|---:|
| FR-05 | 40 | 40 | 33 | 0 | 7 | 0 |
| FR-07 | 45 | 45 | 12 | 5 | 28 | 0 |
| FR-14 | 40 | 40 | 23 | 10 | 7 | 0 |
| **Total** | **125** | **125** | **68** | **15** | **42** | **0** |

`BLOCKED` means the case was attempted, but the available specification/SRS does not provide a sufficiently clear oracle to assign PASS or FAIL. The 15 workbook `FAIL` outcomes include earlier recorded failures as well as findings from the latest run; they are not the same metric as the 11 failed assertions in its Newman report.

## 7. Bugs Found

The duplicate-product behavior is reproduced by both the saved manual evidence and the isolated Newman run: adding product ID 2 twice returned two cart rows (quantities 1 and 2) rather than one row with quantity 3, contrary to SRS FR-07. Newman also accepted regular-user JWTs on FR-14 category PUT and DELETE requests (HTTP 200 rather than the expected 403 under SRS FR-12). Both role probes targeted a non-existent category ID to avoid modifying seeded data. The other four manual failures concern quantity zero/negative and missing fields; their API-level oracles need clarification before reporting as confirmed defects. No GitHub Issue URL is currently recorded, and no new issue was created.

## 8. Postman Features Used

The exported collection configures request folders for FR-05, FR-07, and FR-14, an environment with `baseUrl`/`studentId`/`token`, Bearer authentication, a collection-level script that sets `X-Student-Id`, request bodies, and Postman test scripts. Newman execution confirms the script log, and the imported Desktop collection visibly contains the script. The genuine Desktop Console screenshot remains **PENDING_HUMAN**. No monitor, mock server, or data-file execution is evidenced.

## 9. CI/CD Integration

Workflow configuration and remaining CI work are documented in `CI_CD_REPORT.md`. No GitHub Actions passing/failing run URLs or corresponding CI screenshots are recorded yet; existing local Newman reports do not satisfy that requirement.

See `CI_CD_REPORT.md` and `evidence/ci/`.

## 10. Agent Skill — AI-driven API Test Generator

- Design overview: Parse authoritative requirements, derive traceable test candidates, flag unspecified oracles, and record human approval before execution.
- Self-drawn diagram: `agent-skill/diagram.png`
- Pseudocode: `agent-skill/pseudocode.md`
- Demonstration video: Optional; none recorded.

## 11. Limitations and Lessons Learned

Key lessons proposed for review: separate requirements from examples and implementation observations; do not claim a security property from an unrelated input probe; use NEEDS CLARIFICATION when the oracle is absent; keep verdicts separate from execution outcomes; and never fabricate runs, screenshots, issues, or AI interactions. All 125 workbook cases now have execution statuses, including 42 `BLOCKED` cases. The self-drawn diagram and GitHub CI runs remain outstanding.

## 12. References

- EShop SUT repository and API specification: https://github.com/ttbhanh/eshop-sut
- Course materials: HW06 API Testing assignment PDF supplied by the student.

## 13. Remaining student actions

1. Fill in student name, course/class, repository URL, and group-duplication check.
2. Execute the unrun tests and update actual results/evidence only from genuine runs.
3. Confirm and report genuine defects through GitHub Issues with real evidence.
4. Configure a reachable `BASE_URL` and `STUDENT_ID` GitHub Actions variable, then capture one passing and one failing Actions run.
5. Draw/export the required Agent Skill diagram personally; review/personalize the suggested AI Critique draft.
6. Refresh the commit log and prepare the final submission ZIP/PDF.
