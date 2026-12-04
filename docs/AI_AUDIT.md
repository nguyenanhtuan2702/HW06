# AI Audit Report — HW06 API Testing (FR-05, FR-07, FR-14)

**Student ID:** 23120184
**Assignment:** HW06 — API Testing
**Features in this audit:** FR-05 — Product Listing / Search; FR-07 — Shopping Cart; FR-14 — Category Management
**Audit coverage:** AI-assisted analysis, test design, test-case generation, human-audit support, Postman guidance, execution records, and workbook preparation for the three selected APIs. Detailed historical prompt/output records are strongest for FR-07; FR-05/FR-14 design documents added later are source-grounded consolidations and clearly label reproducible prompt templates rather than claiming they are verbatim historical prompts.

> **Important record-keeping note:** This report is reconstructed from the saved conversation and the generated artifacts available at the time of preparation. Where the conversation contains only a short continuation instruction, it is recorded as such. Reproducible prompt templates are identified as templates and are not presented as verbatim prompts. Exact interaction times were not retained in the saved artifacts and are therefore marked **Not captured** rather than estimated.

---

## 1. AI Usage Declaration

I used AI tools to assist with the following HW06 activities for FR-05, FR-07, and FR-14:

- Analyze the EShop API specification and identify documented behavior, request fields, authentication requirements, and specification gaps.
- Apply test-design techniques: Equivalence Partitioning, Boundary Value Analysis, Security Testing, and Response Schema Validation.
- Generate 35 candidate API test cases for FR-07.
- Prepare consolidated design records for FR-05 and FR-14 from the API specification, SRS, workbook, and existing artifacts; their original interaction prompts were not retained verbatim.
- Support human review of the 35 generated cases and prepare a draft audit classification.
- Explain and guide manual Postman request setup and execution. The student executed the requests and supplied the screenshots/results; AI did not execute Postman on the student's machine.
- Prepare and update Excel test-case workbooks using the test data and execution observations supplied in the conversation.
- Prepare and execute an FR-07 student-extension task to identify five genuinely additional student-designed test cases, then review and document the resulting artifacts.
- Review the repository against the assignment, verify an earlier execution claim, correct INCOMPLETE oracles, rebuild the Postman collection with one request per workbook case, re-run Newman, and draft bug reports (Claude Code, Section 11).

The student remains responsible for reviewing the original requirements, approving or correcting AI-generated content, executing the tests, capturing genuine evidence, and making the final submission decisions.

### AI tools used / planned

| Tool | Use status | Purpose |
|---|---|---|
| ChatGPT (OpenAI) | Used | Requirements analysis, test-design analysis, test-case generation, audit-draft assistance, Postman guidance, and workbook/report preparation |
| Copilot SDK in VS Code | Used | Reviewed the FR-07 suite and implementation, identified coverage gaps, generated five student-added test designs, updated the workbook, and prepared audit/report files |
| Claude Code (Claude Opus 5.5, Claude desktop app) | Used | Gap review against the assignment PDF, verification of the earlier full-run claim, oracle correction, collection rebuild, Newman re-run, workbook/report/bug-report updates (Section 11) |

---

## 2. Interaction Log

### Interaction FR07-AI-01 — API Specification Analysis

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured in the saved audit artifact |
| Assignment / feature | HW06 — FR-07 Shopping Cart |
| Task | Analyze the FR-07 part of the EShop API specification before generating test cases |
| Source used | `eshop-sut/api_specification.md`, Section 4 — Cart & Orders |
| Actual user instruction captured | “oke sang phần ai đi cho fr-07 đi” |
| Output artifact | `docs/FR07/AI_01_FR07_Specification_Analysis.md` |

**AI output summary**

- Identified `GET /api/cart` and `POST /api/cart`.
- Recorded the Bearer JWT requirement for Cart & Orders APIs.
- Extracted the illustrated POST body fields: `id`, `name`, `price`, and `quantity`.
- Distinguished fields/types shown in an example from formally declared schema constraints.
- Marked response schemas, success/error status codes, field requiredness, numeric ranges, duplicate-item behavior, product-existence validation, and cart isolation as not specified where the source did not define them.
- Produced testing considerations and a list of specification gaps.

**Human review / disposition**

The analysis was checked against the cited API specification section. The resulting artifact explicitly distinguishes `EXPLICIT`, `ILLUSTRATED`, and `NOT SPECIFIED`. It is a planning document, not the final test-case set.

**Prompt record limitation**

The actual user instruction was a short request to start the AI phase; no separate long-form prompt was entered verbatim in the chat. `AI_01_FR07_Specification_Analysis.md` includes a reusable prompt template, clearly labelled as a template rather than an exact transcript.

---

### Interaction FR07-AI-02 — Equivalence Partitioning

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured |
| Assignment / feature | HW06 — FR-07 Shopping Cart |
| Task | Partition request inputs into representative equivalence classes |
| Inputs | AI-01 analysis and EShop FR-07 API specification |
| Output artifact | `docs/FR07/AI_02_FR07_Equivalence_Partitioning.md` |
| Prompt record | The saved AI-02 artifact contains a **reproducible prompt template**. The exact standalone prompt submitted in the original interaction was not separately retained; do not claim the template is a verbatim transcript. |

**AI output summary**

The analysis created 49 equivalence partitions across:

- JWT authentication;
- Product ID (`id`);
- Product name (`name`);
- Price (`price`);
- Quantity (`quantity`);
- Request-body structure;
- Repeated product addition.

The analysis mapped the five manually explored scenarios to relevant partitions and emphasized that partitions are not the same as test cases. It kept exploratory partitions separate from explicit requirements.

**Human review / disposition**

The partition set is a design aid. The student must confirm that representative values are useful, remove redundant combinations, and avoid treating exploratory input classes as confirmed business rules.

---

### Interaction FR07-AI-03 — Boundary Value Analysis

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured |
| Assignment / feature | HW06 — FR-07 Shopping Cart |
| Task | Perform Boundary Value Analysis using AI-01 and AI-02 |
| Actual user instruction captured | “bỏ vô doc rồi á típ ik” (continuation request in the context of the next planned AI stage) |
| Inputs | AI-01 specification analysis, AI-02 equivalence partitions, and the five manual observations |
| Output artifact | `docs/FR07/AI_03_FR07_Boundary_Value_Analysis.md` |
| Prompt record | The output artifact includes a reproducible prompt under “Prompt used for AI-03”; it should be treated as a reproducible record, not automatically as a verbatim transcript of the short user instruction. |

**AI output summary**

- Examined candidate boundary probes for quantity, price, Product ID, product-name length, request-body structure, and JWT expiry.
- Distinguished possible boundary probes from formal specification boundaries.
- Identified that the FR-07 API section does not define numeric ranges, string-length limits, body-size limits, or token lifetime.
- Clarified that missing fields, wrong data types, authentication categories, and duplicate-item sequences are not numeric/length BVA cases by themselves.
- Mapped the five manual observations to the appropriate test-design techniques.

**Human review / disposition**

Values such as `0`, `1`, and `2` are candidate probes only where no authoritative minimum/maximum is specified. Do not present them as formal boundaries without a supporting requirement.

---

### Interaction FR07-AI-04 — Security Testing Analysis

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured |
| Assignment / feature | HW06 — FR-07 Shopping Cart |
| Task | Map applicable security requirements and design FR-07 security scenarios |
| Actual user instruction captured | “oke xong rồi tiếp đi” (continuation request following AI-03) |
| Inputs | API specification, SRS/security requirements in the EShop repository, and prior FR-07 analysis artifacts |
| Output artifact | `docs/FR07/AI_04_FR07_Security_Testing.md` |

**AI output summary**

- Mapped SEC-01–SEC-07 to the selected Cart endpoints, distinguishing directly applicable, partially applicable, and not-applicable requirements.
- Identified JWT authentication (SEC-02) as directly applicable.
- Identified safe rendering of user-controlled values (SEC-04) as requiring UI verification in addition to API testing.
- Identified parameterized-query protection (SEC-05) as requiring API probes plus source-code inspection for confirmation.
- Treated cart ownership / cross-user isolation as exploratory unless an authoritative requirement defines it.
- Prepared security scenarios for authentication failures, cart isolation, safe rendering, SQL-related input handling, response confidentiality, and no-side-effect checks.

**Human review / disposition**

The student must verify the SEC mapping against the current SRS. A Postman response alone cannot prove safe UI rendering or parameterized SQL implementation. Do not claim SEC-04 or SEC-05 has passed without the relevant UI/source evidence.

**Prompt record limitation**

The AI-04 artifact stores a task-level prompt record describing the security-analysis request. The exact short user instruction in the conversation was “oke xong rồi tiếp đi”; the report must not misrepresent the task-level description as a verbatim user-entered prompt.

---

### Interaction FR07-AI-05 — Response Schema Validation

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured |
| Assignment / feature | HW06 — FR-07 Shopping Cart |
| Task | Analyze response-schema validation for GET and POST Cart |
| Actual user instruction captured | “tiếp đi” (continuation request following AI-04) |
| Inputs | API specification, EShop SRS/README FR-07, and manual Postman observations supplied in the conversation |
| Output artifact | `docs/FR07/AI_05_FR07_Response_Schema_Validation.md` |
| Prompt record | The AI-05 artifact contains a reproducible prompt explicitly labelled as such. It is not claimed to be a verbatim transcript of a separately submitted long prompt. |

**AI output summary**

- Compared documented response contracts with observed Postman responses.
- Recorded observed examples: empty GET Cart response `[]`; populated GET Cart array with cart-item fields; POST success `{"message":"Added to cart"}`; missing-JWT response observed as `401` with `{"error":"Unauthorized"}`.
- Proposed candidate schemas based on observed responses while labelling them as observations, not normative API contracts.
- Produced a response-schema validation matrix and identified specification gaps.

**Human review / disposition**

The student supplied the Postman screenshots/results. ChatGPT did not execute the API. Observed status codes and response shapes must remain labelled `OBSERVED` unless confirmed by an authoritative specification.

---

### Interaction FR07-AI-06 — Generate 35 Candidate Test Cases

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured |
| Assignment / feature | HW06 — FR-07 Shopping Cart |
| Task | Generate 35 distinct AI candidate test cases based on AI-01 through AI-05 and authoritative EShop sources |
| Actual user instruction captured | “xong rồi á tiếp đi” (continuation request following AI-05) |
| Inputs | AI-01 to AI-05; `api_specification.md`; EShop README/SRS requirements identified in the generation record; five manual test observations |
| Prompt record | A detailed generation prompt is retained in `AI_AUDIT_ENTRY_FR07_AI06.md`. See that entry for the full prompt text. |
| Output artifacts | `docs/FR07/AI_06_FR07_AI_Generated_Test_Cases.md`; updated workbook `HW06_Test_Cases_FR07_5_Manual_plus_35_AI.xlsx` |

**AI output summary**

ChatGPT generated 35 candidate test cases spanning:

- positive functional behavior and response characterization;
- GET/POST authentication cases;
- user-cart isolation candidates;
- Product ID partitions;
- product-name partitions and safe-rendering candidates;
- price partitions;
- additional quantity partitions.

The generation prompt explicitly instructed the AI not to duplicate the five manual cases already executed: quantity `0`, quantity `-1`, duplicate product, missing Product ID, and missing Quantity. It also instructed the AI not to fabricate execution results or evidence.

**Human review / disposition**

The 35 AI-generated cases are candidate designs. They were not executed by ChatGPT. Execution status was left as `NOT RUN` pending real Postman execution and student review.

---

### Interaction FR07-AI-07 — Human Audit Assistance for 35 AI Cases

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured |
| Assignment / feature | HW06 — FR-07 Shopping Cart |
| Task | Review 35 AI-generated candidate cases using VALID / INVALID / INCOMPLETE classifications |
| Actual user instruction captured | “Oke tiếp đi” (continuation request following AI-06) |
| Inputs | AI-01 to AI-06 documents, the workbook containing five manual and 35 AI cases, API specification, and referenced SRS requirements |
| Output artifacts | `docs/FR07/AI_07_FR07_Human_Audit_Draft.md`; `HW06_Test_Cases_FR07_5_Manual_plus_35_AI_Audited.xlsx`; `AI_AUDIT_ENTRY_FR07_HUMAN_AUDIT.md` |

**AI-assisted audit result**

| Verdict | Count |
|---|---:|
| VALID | 26 |
| INVALID | 0 |
| INCOMPLETE | 9 |
| **Total** | **35** |

The nine INCOMPLETE cases were identified as needing additional oracle, setup, or cross-layer clarification (including response-schema expectations, expired-token setup, cart ownership/isolation, and UI verification for safe rendering).

**Human review / disposition**

This output remained an AI-assisted audit draft; on 2026-12-03 the student accepted the proposed 26 VALID / 9 INCOMPLETE verdict set as a batch KEEP decision. No individual changes were requested. The 35 AI-generated cases remain `NOT RUN`; no Actual Result or evidence was fabricated.

**Prompt record limitation**

The actual user instruction was the short continuation request shown above. The detailed audit criteria were inferred from the agreed HW06 workflow and assignment requirements. Do not describe a separate long-form prompt as having been entered verbatim if it was not.

---

### Interaction FR07-POSTMAN-01 — Manual Postman Guidance and User Execution

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Multiple interactions; exact times not captured in this saved report |
| Task | Explain how to create and send Postman requests for the FR-07 Cart workflow and related baseline requests |
| User interaction examples | “tiếp tục request”; “oke tuepes đi”; “oke tiếp đi”; subsequent screenshots and requests for help with individual Postman steps |
| Inputs | EShop running locally; endpoint details from `api_specification.md`; test account and product data returned by the local SUT |
| Output | Step-by-step Postman guidance for GET Products, GET Categories, POST Login, GET Cart, POST Add to Cart, and negative/exploratory tests |
| Execution responsibility | The student operated Postman, sent the requests, and supplied screenshots. ChatGPT did not execute requests on the student's computer. |

**Manual observations supplied by the student**

1. `GET /api/products` returned `200 OK` and product data.
2. `GET /api/categories` was configured as a baseline request (retain the student's actual response screenshot/status as evidence).
3. `POST /api/login` returned `200 OK`, a token, and user information. The screenshot appeared to include a `password` field in the returned user object; this was flagged for source/specification verification before reporting as a confirmed issue.
4. `GET /api/cart` returned `200 OK` and `[]` for the then-empty cart.
5. `POST /api/cart` with a valid token and a positive quantity returned `200 OK` with `{"message":"Added to cart"}`; a subsequent GET showed the item.
6. A POST without JWT returned `401 Unauthorized` with `{"error":"Unauthorized"}`; a subsequent GET showed no state change for that rejected request.
7. Quantity `0` returned `200 OK`; a subsequent GET showed cart entries with quantity `0`.
8. Quantity `-1` returned `200 OK`; a subsequent GET showed an entry with quantity `-1`.
9. Repeated addition of the same Product ID was observed to create separate cart entries in the supplied GET response. The student should verify the SRS rule and ensure the test data/state are controlled before finalizing a defect report.
10. A request missing Product ID returned `200 OK`; the subsequent GET response showed an entry without the `id` field.
11. A request missing Quantity was also attempted; the supplied screenshot showed `200 OK` and `Added to cart`, and a cart entry without a `quantity` field was visible in the following GET response.

**Important classification note**

These are student-supplied execution observations. They are not AI-generated results. The API specification/SRS must be used to decide whether each observation violates a documented requirement or is an exploratory finding requiring clarification.

---

### Interaction FR07-EXCEL-01 — Manual Test-Case Workbook Preparation

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured |
| Task | Populate the FR-07 Excel test-case template with the five manually executed test cases |
| Actual user instruction captured | “Viết dùm tui file excel cho 5 tc kiểm thủ công rồi mới sang giai đoạn AI” |
| Inputs | User-provided workbook/template, five Postman execution observations, and associated screenshots |
| Output artifact | `HW06_Test_Cases_FR07_5_Manual.xlsx` (later incorporated into the workbook containing five manual and 35 AI cases) |

**AI output summary**

The workbook was populated with the five manual cases: quantity `0`, quantity `-1`, duplicate product, missing Product ID, and missing Quantity. Fields included test identifiers, scenario, request details, expected/actual observations, execution status, verdict rationale, and evidence references where available.

**Human review / disposition**

The student must verify all values, paths, statuses, and rationales against the screenshots. The workbook's `Verdict` (test-design quality) must remain separate from `Execution` (actual runtime outcome).

---

### Interaction FR07-EXCEL-02 — Append AI Cases and Prepare Audited Workbook

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured |
| Task | Append the 35 AI-generated candidates to the FR-07 workbook and then create an AI-assisted human-audit draft |
| Inputs | Existing workbook, AI-06 generated cases, AI-07 audit analysis |
| Output artifacts | `HW06_Test_Cases_FR07_5_Manual_plus_35_AI.xlsx`; `HW06_Test_Cases_FR07_5_Manual_plus_35_AI_Audited.xlsx` |

**AI output summary**

The workbook retained the five manual cases and added 35 AI-generated cases. The audited copy populated AI-case verdicts and rationales. AI-generated cases remained `NOT RUN`; actual execution results and evidence were not fabricated.

**Human review / disposition**

The student accepted the 26 VALID / 9 INCOMPLETE classification as a batch. The student should still verify workbook integrity, formulas/summary, case IDs, execution statuses, and evidence references before submission.

---

### Interaction FR07-PROMPT-01 — Prepare Copilot Prompt for Student Extension

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured |
| Task | Draft a detailed Copilot Agent prompt to inspect the existing FR-07 suite and identify five genuinely uncovered student-designed test cases |
| Actual user instruction captured | “đưa tui promt chi tiết để tui kiu copilot làm lại phần này đi chứ tui chưa thấy bạn làm chưa ổn làm phần task này là làm về gì á” |
| Output | Detailed Copilot prompt covering repository inspection, coverage-gap analysis, non-duplication, security/state-transition focus, expected-result traceability, Excel updates, and deliverables |
| Status | Prompt preparation completed; the same extension task was subsequently executed by Copilot SDK in VS Code and is logged below. |

**Human review / disposition**

The original output identifies a prepared prompt, while actual execution was completed in a separate Copilot SDK in VS Code interaction. The saved output and workbook update must still be reviewed by the student.

---

### Interaction FR07-STUDENT-EXTENSION-01 — Execute Student Extension

| Field | Record |
|---|---|
| AI tool | Copilot SDK in VS Code |
| Date | 2026-12-03 |
| Time | Not captured |
| Task | Inspect the existing FR-07 suite and implementation, replace the unsuitable SQL-oriented case, design exactly five additional test cases, update the Excel workbook, and create audit/report artifacts |
| Actual task prompt | A full copy of the user-supplied task was attached as `Pasted text #1.txt`. It instructed repository inspection, coverage-gap comparison, exactly five original cases, security/state-transition coverage, traceable oracles, workbook updates, and anti-fabrication controls |
| Inputs | FR-07 AI-01 through AI-07 documents, `HW06_Test_Cases.xlsx`, `api_specification.md`, `README.md`, and `eshop-sut/backend/server.js` |
| Output artifacts | `docs/FR07/AI_08_FR07_Student_Added_Test_Cases.md`, `docs/FR07/AI_AUDIT_ENTRY_FR07_STUDENT_EXTENSION.md`, and `test-cases/HW06_Test_Cases.xlsx` |

**Actual AI output summary**

Copilot produced `STU_FR07_001` through `STU_FR07_005` and added five rows to the workbook. It kept execution fields as `NOT RUN`, actual results as `NOT EXECUTED`, and evidence as `PENDING`. The first workbook/report draft used a SQL-oriented name case; subsequent human review identified it as unsuitable for the Cart implementation, so the case was replaced with a User-ID/ownership-spoofing test.

**Proposed human-review disposition**

Recommend KEEP for STU-001, STU-003, STU-004, and STU-005, and KEEP STU-002 in its corrected ownership-spoofing form. The student accepted all five KEEP recommendations as a batch on 2026-12-03. Each case still requires genuine Postman execution. No PASS/FAIL or screenshot claim is created by this audit entry.

---

## 3. Output Artifact Inventory

| Artifact | Purpose | Status / note |
|---|---|---|
| `docs/FR07/AI_01_FR07_Specification_Analysis.md` | Specification analysis | Created; review against current group repository version |
| `docs/FR07/AI_02_FR07_Equivalence_Partitioning.md` | Equivalence classes | Created; 49 partitions are not 49 test cases |
| `docs/FR07/AI_03_FR07_Boundary_Value_Analysis.md` | Boundary-value analysis | Created; most numeric/string limits are exploratory because no formal bounds were found in the cited section |
| `docs/FR07/AI_04_FR07_Security_Testing.md` | Security analysis and scenario design | Created; some checks require UI or source-code inspection |
| `docs/FR07/AI_05_FR07_Response_Schema_Validation.md` | Response observations and candidate schema checks | Created; observed responses are not automatically normative schemas |
| `docs/FR07/AI_06_FR07_AI_Generated_Test_Cases.md` | 35 AI-generated candidate tests | Created; retained, execution pending |
| `docs/FR07/AI_07_FR07_Human_Audit_Draft.md` | Draft human audit of 35 AI cases | Created; batch KEEP disposition accepted, execution pending |
| `test-cases/HW06_Test_Cases_FR07_5_Manual_plus_35_AI.xlsx` | Five manual + 35 AI cases | Created |
| `test-cases/HW06_Test_Cases_FR07_5_Manual_plus_35_AI_Audited.xlsx` | Workbook with draft verdicts/rationales | Created; batch disposition accepted |
| `docs/FR07/AI_AUDIT_ENTRY_FR07_AI06.md` | AI-06 prompt/output record | Created |
| `docs/FR07/AI_AUDIT_ENTRY_FR07_HUMAN_AUDIT.md` | AI-assisted human-audit entry | Created |
| `docs/FR07/AI_08_FR07_Student_Added_Test_Cases.md` | Five student-designed FR-07 additions | Created; KEEP accepted as a batch, execution remains required |
| `docs/FR07/AI_AUDIT_ENTRY_FR07_STUDENT_EXTENSION.md` | Copilot student-extension prompt/output audit | Created |
| `docs/FR05/AI_01_FR05_Specification_Analysis.md` through `docs/FR05/AI_08_FR05_Student_Added_Test_Cases.md` | FR-05 design techniques, generation, audit, and student additions | Consolidated records; prompt templates are not historical transcripts |
| `docs/FR14/AI_01_FR14_Specification_Analysis.md` through `docs/FR14/AI_08_FR14_Student_Added_Test_Cases.md` | FR-14 design techniques, generation, audit, and student additions | Consolidated records; prompt templates are not historical transcripts |
| `test-cases/HW06_Test_Cases.xlsx` | Workbook containing manual, 35 AI, and five student-added FR-07 cases, plus FR-05/FR-14 suites | Selected Newman outcomes recorded; FR-07 manual failures retain the additional isolated-run evidence |
| `reports/newman/FR07_Newman_Isolated_Smoke_20261203.html` | Isolated local smoke run | Removed on 2026-12-04: the HTML contained JWTs from the local SUT (see Section 11.7) |
| `reports/newman/FR07_Newman_Isolated_Full_20261203.html` | Isolated local full collection run | Removed on 2026-12-04: the HTML contained JWTs from the local SUT (see Section 11.7) |
| `postman/HW06_Collection.json` | FR-05 product search, FR-14 category/authentication, and FR-07 tests; collection-level `X-Student-Id` pre-request script | 25 requests; Newman confirms the script ran for all requests |
| `reports/newman/HW06_Newman_Full_20261203.html` | Earlier full Newman run | Historical: 14 requests, 21 assertions, 1 duplicate-product assertion failure |
| `reports/newman/HW06_Newman_Full_20261203.json` | Earlier sanitized Newman summary | Historical run; headers, bodies, and environment values omitted |
| `reports/newman/HW06_Newman_Full_20261203.log` | Earlier Newman CLI and console output | Historical run; records the X-Student-Id console log |
| `reports/newman/HW06_Newman_All_APIs_20261203.html` | Expanded FR-05/FR-07/FR-14 Newman run | 25 requests, 33 assertions; duplicate-cart and two category-role failures |
| `reports/newman/HW06_Newman_All_APIs_20261203.json` | Sanitized expanded Newman summary | Includes request/response status and assertion results; omits headers, bodies, and environment values |
| `reports/newman/HW06_Newman_All_APIs_20261203.log` | Expanded Newman CLI and console output | Confirms the collection pre-request script ran for all 25 requests |
| `reports/newman/FR05_Newman_20261203.html` / `.json` / `.log` | Dedicated FR-05 folder run | 2 requests, 3 assertions, 0 failures |
| `reports/newman/FR07_Newman_20261203.html` / `.json` / `.log` | Dedicated FR-07 run including smoke/setup requests | 14 requests, 21 assertions, 1 duplicate-product failure |
| `reports/newman/FR14_Newman_20261203.html` / `.json` / `.log` | Dedicated FR-14 run including smoke/setup requests | 13 requests, 17 assertions, 2 regular-user role-boundary failures |
| `evidence/pre-request/X-Student-Id-Console.png` | Postman Desktop Console screenshot | Captured by the student in Postman Desktop: the Console shows `X-Student-Id: 23120184` logged by the collection pre-request script |
| `evidence/FR-05/` and `evidence/FR-14/` | Feature-specific application screenshots | Done in interaction 15 (Section 11.6): Postman Desktop screenshots of 7 key failing cases |

---

## 4. Human Review and Responsibility

The following actions remain the student's responsibility:

1. Read and approve/correct each AI-07 verdict and rationale.
2. Verify source references against the current `eshop-sut` API specification and SRS/README.
3. Execute AI-generated test cases in Postman/Newman where appropriate.
4. Record actual status, actual response, execution verdict, and screenshot only after genuine execution.
5. Confirm test data is controlled and clean up disposable cart data where appropriate.
6. Validate potential defects against explicit requirements before creating GitHub Issues.
7. Review the completed Copilot student-extension artifacts and execution fields.
8. Write the required AI Critique based on observed strengths, weaknesses, and corrections rather than generic claims.

### Distinguish these fields in the workbook

- **Verdict (`VALID / INVALID / INCOMPLETE`)** evaluates whether the test-case design is sound, sufficiently specified, and usable.
- **Execution (`PASS / FAIL / BLOCKED / NOT RUN`)** records the actual SUT execution outcome.

A test case can be `VALID` while `NOT RUN`. A test case with a useful idea but an undefined expected-result oracle may be `INCOMPLETE`. Do not use `FAIL` as a substitute for `INCOMPLETE`.

---

## 5. Prompt and Timestamp Completeness Notes

- Exact local interaction times were not retained in the generated artifacts. Do not estimate them. If the chat interface exposes timestamps, add the actual values before final submission.
- Some interactions were short continuation instructions (for example, “tiếp đi” or “Oke tiếp đi”) whose meaning depended on the already agreed workflow. These are recorded as the actual captured user instructions.
- Prompt templates in AI-01, AI-02, AI-03, and AI-05 are useful for reproducibility but are not automatically verbatim records of the exact prompt entered in the original conversation.
- AI-06 has a detailed prompt retained in `AI_AUDIT_ENTRY_FR07_AI06.md`.
- AI-07 was produced from a short continuation instruction plus the HW06 audit criteria. Do not claim a separate long user prompt was entered verbatim.
- Copilot's five-case extension design was completed and logged. At the time this section was first written they had not been executed; the later full workbook run and current results are recorded in Section 10.

---

## 6. Final Audit Status (Current)

| Activity | Status |
|---|---|
| FR-05 specification/technique records | Consolidated design documents added; source verification required; original prompts were not retained verbatim |
| FR-14 specification/technique records | Consolidated design documents added; source verification required; original prompts were not retained verbatim |
| FR-07 specification analysis | Completed; student verification required |
| Equivalence Partitioning | Completed; student verification required |
| Boundary Value Analysis | Completed; exploratory bounds must remain labelled |
| Security Testing analysis | Completed; UI/source checks remain where applicable |
| Response Schema Validation analysis | Completed; response schemas are partly observational |
| FR-05 AI candidate tests and audit | 35 candidates; 9 VALID, 26 INCOMPLETE, 0 INVALID; five additional proposals accepted as a batch |
| FR-14 AI candidate tests and audit | 35 candidates; 18 VALID, 17 INCOMPLETE, 0 INVALID; five additional proposals accepted as a batch |
| FR-07 AI candidate tests and audit | 35 candidates; draft audit has 26 VALID, 9 INCOMPLETE, 0 INVALID |
| Five manual Postman cases | Student executed; screenshots/results supplied in conversation |
| Five additional FR-07 student-designed cases beyond the 35 AI cases | STU_FR07_001 through STU_FR07_005; KEEP accepted as a batch; later execution results are in the workbook |
| Student-extension execution | All STU cases run in the full collection run (Section 11): STU_FR05_003, STU_FR07_001/003/005, STU_FR14_001/002 FAIL; the rest PASS |
| Execution status for the workbook | All 125 cases executed from the committed collection: 78 PASS, 47 FAIL, 0 BLOCKED, 0 NOT RUN (Section 11) |
| Latest full Newman run | `reports/newman/HW06_Full_Collection_20261203.*`: 130 collection requests, 291 assertions, 64 failed; supersedes the Section 10 run |
| Bug reports | 12 bugs in `docs/BUG_REPORTS.md`; GitHub Issues #204–#215 on `nguyenanhtuan2702/eshop-sut` |
| Earlier expanded all-API Newman run | Historical report: 25 requests, 33 assertions, three failures (duplicate product and two role-boundary checks); superseded for workbook coverage by the full workbook run |
| Per-feature Newman reports | FR-05, FR-07, and FR-14 reports record selected collection folders and smoke/setup requests; full workbook run is a separate report |
| Postman coverage | One request per workbook case in folders `01`–`03` of the committed collection; admin credentials come from the private environment only |
| FR-05/FR-14 per-feature screenshots | Postman Desktop screenshots of 7 key failing cases in `evidence/FR-05/` and `evidence/FR-14/` (Section 11.6) |
| Postman Desktop Console screenshot | Captured by the student in Postman Desktop: the Console shows `X-Student-Id: 23120184` logged by the collection pre-request script |
| GitHub Actions CI/CD evidence | Passing run 47138102110 (commit 014312c) and failing run 47138317711 (commit 884ce8e) with screenshots; see `docs/CI_CD_REPORT.md` |

---

## 7. Declaration for Final Submission

This report documents the AI assistance used during HW06 based on the available conversation and saved artifacts. It includes explicit limitations where exact prompts or timestamps were not retained. The student accepted the proposed case/verdict disposition as a batch KEEP decision. The full workbook execution is recorded in Section 10; screenshots and GitHub Actions evidence remain outstanding. No unexecuted test result, screenshot, GitHub Actions run, or exact timestamp is claimed as genuine evidence.

## 8. Supplemental Interaction — Complete Remaining HW06 Artifacts

| Field | Record |
|---|---|
| AI tool | Copilot SDK in VS Code |
| Date | 2026-12-03 |
| Task | Continue the unfinished HW06 tasks from the supplied assignment PDF, propose and prepare human-review decisions, and leave the student able to accept or reject them. |
| User instruction available in the conversation | “đọc file sau và thực hiện các task còn dang dở các phần human review thì bạn cứ đề xuất và thực hiện tui chỉ cần ghi là là giữ hay khog thôi” |
| Inputs | Existing HW06 artifacts, assignment requirements carried forward in the conversation, `D:\eshop-sut\api_specification.md`, and `D:\eshop-sut\README.md` SRS. |
| Outputs | FR-05/FR-14 test-case proposals and audit docs; updated workbook; completed report/CI status; suggested AI Critique; completed Agent Skill pseudocode; configurable `baseUrl` in the Postman collection. |
| Execution status | FR-05 workbook: 3 PASS / 37 NOT RUN. FR-07 workbook: 2 PASS / 5 FAIL / 38 NOT RUN. FR-14 workbook: 8 PASS / 2 FAIL / 30 NOT RUN. Per-feature reports are local Newman runs, not GitHub Actions. No unexecuted case or screenshot is claimed as executed. |

### Supplemental candidate review summary

| Feature | AI cases | Proposed AI verdicts | Original-case proposals | Student approval |
|---|---:|---|---:|---|
| FR-05 | 35 | 9 VALID, 26 INCOMPLETE | 5 | Accepted as batch KEEP |
| FR-07 | 35 | 26 VALID, 9 INCOMPLETE (existing AI-07 draft) | 5 prior manual + 5 extension | Accepted as batch KEEP |
| FR-14 | 35 | 18 VALID, 17 INCOMPLETE | 5 | Accepted as batch KEEP |

Case-level rationales for FR-05 and FR-14 are recorded in the workbook's `Notes` column. The API does not define many response schemas or status codes; incomplete/exploratory cases are intentionally not promoted to confirmed requirements.

### Supplemental artifact inventory

| Artifact | Current status |
|---|---|
| `docs/FR05/AI_01_FR05_Specification_Analysis.md` through `AI_09_FR05_AI_Generated_Test_Cases.md` | FR-05 design and case records created; three mapped workbook cases PASS, remaining cases NOT RUN |
| `docs/FR14/AI_01_FR14_Specification_Analysis.md` through `AI_10_FR14_AI_Generated_Test_Cases.md` | FR-14 design and case records created; eight mapped cases PASS, two FAIL, remaining cases NOT RUN |
| `reports/newman/FR05_Newman_20261203.*`, `FR07_Newman_20261203.*`, `FR14_Newman_20261203.*` | Per-feature HTML, sanitized JSON, and CLI logs generated from isolated local SUT runs |
| `test-cases/HW06_Test_Cases.xlsx` | FR-05, FR-07, and FR-14 cases populated; execution status is mixed and summarized per sheet, not uniformly NOT RUN |
| `docs/AI_CRITIQUE.md` | 242-word suggested draft; student authorship/approval required |
| `agent-skill/pseudocode.md` | Completed design/pseudocode; self-drawn diagram remains the student's task |
| `docs/CI_CD_REPORT.md` | Workflow documented; hosted pass/fail run links and screenshots are absent |

The tool name is recorded as **Copilot SDK in VS Code**, matching the assistant runtime used here; it is not labelled as Copilot Chat.

## 9. Supplemental Interaction — Complete Per-Feature Deliverables

| Field | Record |
|---|---|
| AI tool | Copilot SDK in VS Code |
| Date / time | 2026-12-03; exact interaction time not captured |
| User prompt | “sao mà tui thấy bạn còn làm thiếu các file fr14 và fr05 vậy fr7 cũng thiếu nữa” |
| Clarification | The user identified VS Code Explorer and selected AI test-case design documents, separate Newman HTML/JSON/log reports, per-FR screenshots, and Postman folders/requests; exact filenames were not yet checked. |
| Inputs | Assignment PDF supplied earlier; current repository artifacts; EShop API specification and SRS; existing Postman collection and workbook |
| AI output | Added consolidated FR-05 and FR-14 design records for analysis, partitions, boundaries, security, response schema, generation, audit, and student additions. Existing FR-07 documents were verified. Generated dedicated Newman HTML, sanitized JSON, and CLI logs for all three FRs. Updated workbook evidence links and removed stale NOT RUN notes from executed cases. |
| Execution results at that stage | FR-05: 2 requests / 3 assertions / 0 failures. FR-07: 14 / 21 / 1 failure. FR-14: 13 / 17 / 2 failures. These per-feature runs used a temporary copy of the backend/database and were later supplemented by the full workbook run in Section 10. |
| Limits | The collection already has folders for all three FRs; these are selected executable requests, not all 35 AI candidates. Genuine FR-05/FR-14 screenshots and the Postman Console screenshot remain PENDING_HUMAN because the available UI interface cannot save desktop captures to repository paths. GitHub Actions runs also remain pending. |

## 10. Supplemental Interaction — Full Workbook Execution

| Field | Record |
|---|---|
| AI tool | Copilot SDK in VS Code |
| Date | 2026-12-03 |
| User instruction | “chạy thực thi hết luôn đi chờ gì nữa” |
| Inputs | `test-cases/HW06_Test_Cases.xlsx`, the Postman collection, the EShop API/SRS materials, and an isolated copy of the SUT |
| Work performed | Attempted all 105 workbook cases that had been marked `NOT RUN`, using a temporary Newman collection and fresh isolated database. Prior recorded results were preserved. Cases without a defensible expected-result oracle were marked `BLOCKED`, not reported as passing. |
| Newman result | 139 requests, 104 assertions, 11 failed assertions. The run is saved as `reports/newman/HW06_Workbook_All_Test_Cases_20261203.html`, sanitized `.json`, and `.log`. The source SUT database was not modified; raw output containing credentials/tokens was not copied into the repository. |
| Final workbook status | FR-05: 33 PASS / 0 FAIL / 7 BLOCKED; FR-07: 12 PASS / 5 FAIL / 28 BLOCKED; FR-14: 23 PASS / 10 FAIL / 7 BLOCKED. Total: 68 PASS / 15 FAIL / 42 BLOCKED / 0 NOT RUN. |
| Interpretation | The 11 failed Newman assertions and 15 workbook `FAIL` statuses are different measures: workbook totals also retain earlier recorded results. The 42 `BLOCKED` cases were attempted but lack a clear oracle in the available requirements. |
| Remaining evidence | Genuine FR-05/FR-14 screenshots, the Postman Desktop Console screenshot, and GitHub Actions evidence remain PENDING_HUMAN. Local Newman reports are not CI evidence. |
| Status after review | **Superseded.** A later check (Section 11) found that the temporary collection used for this run was never committed, so the run could not be reproduced from the repository, and that several `BLOCKED` cases hid real defects (for example the HTTP 500 SQL error in STU_FR05_003). The `HW06_Workbook_All_Test_Cases_20261203.*` reports were removed; Git history keeps them. |

## 11. Supplemental Interactions — Gap Review, Verification, and Re-execution (Claude Code)

| Field | Record |
|---|---|
| AI tool | Claude Code, model Claude Opus 5.5, in the Claude desktop app (Code tab) |
| Date / time | 2026-12-03; exact times not captured |

### 11.1 Interaction log

| # | Student prompt (verbatim) | AI output |
|---|---|---|
| 1 | “đọc dùm tôi pj và đợi lệnh tiếp theo” | Read-only summary of the repository: selected APIs, artifacts, execution counts, missing items; flagged the stray committed file whose name is `_20261203.json` followed by a space and a backtick. |
| 2 | “đọc file bài tập sau và bạn xem tui còn thiếu những gì” (with the assignment PDF) | Gap list against the PDF: no passing/failing GitHub Actions runs (all runs stopped at the `BASE_URL` check), no GitHub Issues, no self-drawn diagram, no Console screenshot, no README self-assessment/test summary, no PDFs; weaker items: few executed cases, no schema assertions, INCOMPLETE cases not corrected, few Postman features, AI-audit prompts/times incomplete. |
| 3 | “bạn có thể chụp ảnh evidence được ko” | Explained which screenshots could be captured from real runs and recommended that the student capture the X-Student-Id Console screenshot personally; the diagram must be self-drawn. No screenshot was taken. |
| 4 | “kiểm tra dùm tôi” (with a pasted summary of the Section 10 run) | Verified the counts against the workbook and reports (they matched; host `localhost:3301`; no secrets). Found: the executed collection was not in the repository; STU_FR05_003 returned HTTP 500 `SQLITE_ERROR` (SEC-05) but was `BLOCKED`; TC_FR05_AI_032 created a product without a JWT but was `BLOCKED`; `BLOCKED` was used for executed cases; report §7 omitted these bugs; the log was UTF-16. Confirmed the causes in `eshop-sut/backend/server.js`. |
| 5 | “Sửa hết đi” | Rebuilt the collection, corrected oracles, re-ran Newman, updated workbook and documents (11.2). |
| 6 | “Commit the working tree changes with a sensible message.” | Commit `2d964a5`. |
| 7 | “Tiếp theo nên làm gì” | Proposed order: CI/CD, GitHub Issues, screenshots, student-only items, packaging. |
| 8 | “làm mấy phần này cho tôi lun đi làm trên github này https://github.com/nguyenanhtuan2702/HW06 phần chụp ảnh bạn chụp dùm tui lun cũng được” (with the CI/CD plan pasted) | CI/CD pipeline and both sample runs (11.3). |
| 9 | “làm phần github issues rồi push lên phần issues của repo này https://github.com/nguyenanhtuan2702/eshop-sut nhấn mạnh chỉ push phần gits issue lên thôi không được push gì lên hết” | 12 GitHub Issues created (11.4); no git push. |
| 10 | “oke tiếp theo nên làm gì” | Listed the remaining items: self-drawn diagram, Console screenshot, FR-05/FR-14 Postman screenshots, oracle review, AI Critique, self-assessment, commit/push, PDFs, ZIP. |
| 11 | “Sơ đồ Agent Skill tự vẽ bằng draw.io, Excalidraw hoặc công cụ tương tự, lưu thành agent-skill/diagram.png. Bạn có thể dựa theo agent-skill/pseudocode.md, nhưng phải tự vẽ. này vẽ sao á” | Explained how to read the pseudocode and how to draw a flowchart in draw.io / Excalidraw. No diagram was produced. |
| 12 | “cho tui xin 1 promt để nhờ lucichart vẽ dùm” | Declined: the assignment requires a self-drawn diagram, so no prompt for an AI drawing tool was written. |
| 13 | “agent-skill/pseudocode.md. giờ có ổn tham khảo để vẽ chưa” | Reviewed the pseudocode and listed six gaps against the process actually used (11.5). |
| 14 | “chỉnh dùm tui trc khi tôi vẽ” | Revised `agent-skill/pseudocode.md` (11.5). |
| 15 | “trong lúc tui vẽ thì bạn làm phần này đi Ảnh FR-05 và FR-14 trong Postman: vài ảnh của các ca FAIL quan trọng, như STU_FR05_003 (SQL injection) và TC_FR14_AI_007 (user thường tạo được danh mục). Nếu tiện, kéo thả luôn ảnh vào issue tương ứng.” | Postman Desktop screenshots of 7 key failing cases (11.6). |
| 16 | (pasted list of stale statements to fix: AI_CRITIQUE “unexecuted proposals”, AI_AUDIT Console screenshot PENDING_HUMAN, report §13) | Replaced the stale AI_CRITIQUE sentence; marked the Console and FR-05/FR-14 screenshots as captured in §3/§6 and report §6/§8; added a dated status note to the pre-execution FR-05/FR-07/FR-14 design records instead of rewriting them; rewrote report §13. |
| 17 | “Tui tên Nguyễn Anh Tuấn, MSSV:23120184, lớp Kiểm thử phần mềm - CQ2023/31, link repo bài tập :https://github.com/nguyenanhtuan2702/HW06 bổ sug” (with the two report items to complete) | Filled student name, class and repository URL in the report and README. Asked the student two questions; the student answered that the group-duplication check was done (no duplicate) and that they agree with all Section 4 oracles and the 12 bug reports. Both decisions are recorded in report §2 and §4. |
| 18 | “không cái đó là do tui vẽ ghi vô báo cáo dùm” | Recorded `agent-skill/diagram.png` (Lucidchart) as drawn by the student, per the student's statement, in report §13, README and Section 11.5. |
| 19 | “viết dùm tôi pâhnf AI crituq dùm” | Rewrote `docs/AI_CRITIQUE.md` as a first-person draft covering all three APIs, based on facts in this record (BUG-01/BUG-02 hidden by BLOCKED oracles, the cart SQL-string case, the missing-price case). The file states that it was drafted with Claude Code. |
| 20 | “Chấm điểm dùm tôi đi phần agent thì mai tui mới quay video chắc cho 8 hoặc 9 đi” | Filled the README self-assessment as suggested values: FR-05 28, FR-07 29, FR-14 28, Agent Skills 8 (the student's range 8–9; video not yet recorded); total 93. After recording the video, the student changed Agent Skills to 10; the final self-assessment is 95 (README). |
| 21 | “tạm thơi commit + push + cậm nhật commit log + xuất pdf các file cần thiết có gì mai tui tự zip nhớ chừa chổ để mai tui dan link video agent” | Added a video-link placeholder in report §10, embedded the GitHub Issues screenshots in `BUG_REPORTS.md`, removed the work-in-progress labels, exported PDFs (report, AI audit, AI critique, bug reports, CI/CD report, README) with headless Chrome, committed and pushed, and refreshed `docs/commit-log.txt`. |
| 22 | (pasted review listing pre-submission fixes: exposed JWTs, skill location, Excel summary target, grade sync, agent-skill README, double `.png` extension) “clean up và zip lại dùm tôi được thì bổ sung các git log còn thiếu vào git log” | Verified each item, then applied the fixes (11.7), re-exported the PDFs, committed and pushed, refreshed the commit log, and rebuilt the submission ZIP. |

### 11.2 Work performed in interaction 5

- **Oracle correction (audit).** Every INCOMPLETE / previously `BLOCKED` case received an explicit expected result derived from the API spec, SRS, SEC requirements or RFC 9110 (table in `docs/report.md` §4). The original AI design note is kept in the workbook below the new oracle. These oracle choices are AI-proposed and need the student's review.
- **Collection rebuild.** `postman/HW06_Collection.json` keeps `00 - Smoke Tests` (plus a new admin login that reads `adminEmail`/`adminPassword` from the private environment) and replaces the old folders with `01`–`03`: one request per workbook case (40/45/40), with JSON Schema checks, follow-up state checks via `pm.sendRequest`, a fresh user per FR-07 case, and disposable categories per FR-14 write case. The collection was generated with a helper script kept outside the repository; the committed JSON is self-contained.
- **Execution.** Newman 6.2.3 against an isolated copy of the EShop backend with a fresh database at `http://localhost:3301`: 130 collection requests, 291 assertions, 64 failed; 125 cases → 78 PASS / 47 FAIL. Reports: `reports/newman/HW06_Full_Collection_20261203.html` (sensitive data skipped), sanitized `.json`, UTF-8 `.log`. A scan of these three files found no password, JWT or signing key. (Two older FR-07 HTML reports did contain JWTs; they were removed on 2026-12-04, see Section 11.7.)
- **Workbook.** Expected Status, Expected Response (oracle), Actual Status, Actual Result, Execution, Evidence and Notes updated for all 125 cases from the run; Summary sheet bug counts filled (2/5/5) and the stray `160` cell cleared.
- **Bugs.** `docs/BUG_REPORTS.md` with 12 bugs (BUG-01 … BUG-12), each confirmed in the run and in the SUT source; report §6–§8 and §11 updated.
- **Not done by AI:** GitHub Issues, screenshots, GitHub Actions runs, the self-drawn diagram, and the final AI Critique wording remain the student's tasks.

### 11.3 Work performed in interaction 8 (CI/CD)

- Rewrote `.github/workflows/api-tests.yml`: checks out `ttbhanh/eshop-sut` at a pinned commit, starts the backend on the runner (`localhost:3000`), runs Newman on `postman/HW06_CI_Regression.json`, uploads the HTML report.
- Added `scripts/build-ci-regression.js`, which builds the regression suite from the full collection and the reference run (78 passing cases; 47 known-bug cases excluded), with `--include <CaseID>` for the failing demonstration.
- With the student's permission, set the repository variable `STUDENT_ID` and secrets `ADMIN_EMAIL`, `ADMIN_PASSWORD` with `gh`, and pushed to `main`.
- Passing sample: commit `014312c`, run 47138102110, 199 assertions, 0 failed. Failing sample: commit `884ce8e` (adds TC_FR07_DUPLICATE_001 / BUG-03), run 47138317711, 201 assertions, 1 failed. A third commit restores the passing suite.
- With the student's permission, captured screenshots of both runs with headless Chrome (signed out, so step logs are hidden), downloaded each run's Newman log and HTML artifact with `gh`, and screenshotted the artifacts. Files are in `evidence/ci/pass/` and `evidence/ci/fail/`. These are captures of the real runs; nothing was edited.

### 11.4 Work performed in interaction 9 (GitHub Issues)

- Created issues #204–#215 on `nguyenanhtuan2702/eshop-sut` with `gh issue create`, label `bug`, title `[HW06][BUG-xx] …`. Each body is taken from `docs/BUG_REPORTS.md` and adds the environment, the test case IDs, and links to the Newman report, bug report, and collection in the HW06 repository (pinned to commit `2f68315`).
- BUG-03, BUG-05 and BUG-06 embed the student's existing Postman screenshots from `evidence/FR-07/` (already in the HW06 repository). GitHub only accepts image uploads through the web editor, so the issues were first created without other screenshots. The student later attached the two Postman screenshots of each key FR-05/FR-14 case (Section 11.6) to #204, #205 and #211–#215; `gh issue view` shows two `user-attachments` images in each of those issue bodies.
- Captured each issue page and the filtered issue list with headless Chrome into `evidence/bugs/`.
- As instructed, nothing was pushed to any repository: the documentation updates are local, uncommitted changes.

### 11.5 Work performed in interaction 14 (pseudocode revision)

`agent-skill/pseudocode.md` was revised so that it matches the process used in this assignment:

1. Added a response-schema step (JSON Schema built from the specification).
2. Marked each step `[AI]`, `[CODE]` or `[HUMAN]`, with one AI prompt per technique (partitions, boundaries, state transitions, security, schema).
3. Required a concrete oracle for every case, with its source (`SPEC | SRS | SEC | RFC | NONE`); "record the response" is no longer allowed.
4. Added an explicit human review gate (VALID / INVALID / INCOMPLETE, oracle correction, at least 5 student-added cases).
5. Added export (workbook, Postman collection), Newman execution, and the FAIL → confirm → bug report or back-to-review loop.
6. Added a coverage loop until the targets are met (at least 35 cases per API, all four categories).

Claude Code did not draw or generate `agent-skill/diagram.png`. The student provided the diagram, drawn in Lucidchart, and states it is self-drawn.

### 11.6 Work performed in interaction 15 (FR-05 / FR-14 Postman screenshots)

- With the student's permission, Claude Code controlled Postman Desktop through computer use. It imported `postman/HW06_Collection.json` as a copy ("HW06 - API Testing Copy"), leaving the student's original collection unchanged. It also imported a temporary environment "HW06 - Evidence (localhost:3000)" with `baseUrl`, `studentId` and an admin JWT obtained from the local SUT; Postman moved the JWT into its Local Vault.
- Each case was sent once against the student's local SUT at `http://localhost:3000`, and two screenshots were saved per case: request + response (`<CaseID>_Response.png`) and test results (`<CaseID>_Tests.png`). The cases are one per FR-05/FR-14 bug: STU_FR05_003 (BUG-01), TC_FR05_AI_032 (BUG-02), TC_FR14_AI_007 (BUG-08), TC_FR14_AI_008 (BUG-09), TC_FR14_AI_030 (BUG-10), TC_FR14_AI_032 (BUG-11), TC_FR14_AI_033 (BUG-12). All seven failed in the same way as in the reference run.
- The screenshots are unedited (converted from JPEG to PNG only). No password or JWT value is visible.
- References were added to `docs/BUG_REPORTS.md`, report §6, `evidence/README.md`, and the workbook's Evidence column.
- A misplaced click opened a Postman AI chat about TC_FR14_AI_033; it suggested a code change and stated that it changed nothing. No suggestion was accepted.

### 11.7 Work performed in interaction 22 (pre-submission clean-up)

- **Exposed JWTs.** A scan of all tracked files found 13 JWT-like strings in two older HTML reports, `reports/newman/FR07_Newman_Isolated_Full_20261203.html` (11) and `FR07_Newman_Isolated_Smoke_20261203.html` (2). Both reports were removed from the repository and the submission. The tokens were issued by the local EShop SUT (signed with the demo key published in the SUT source) and expire; they remain in earlier Git history. No admin password was found in any tracked file.
- **Skill location.** `agent-skill/SKILL.md` was moved to `.github/skills/api-test-generator/SKILL.md`, where GitHub Copilot looks for project skills; the folder name matches `name: api-test-generator`. A blank line before the frontmatter was removed. Diagram, pseudocode and demo output stay in `agent-skill/`.
- **Workbook summary.** The FR-07 target was 40 while the header says ≥35 and the total was a fixed 105. All targets are now 35 and the total is `=SUM(D5:D7)` (105).
- **Self-assessment.** The final grade is 95 (Agent Skills 10); interaction 20 now notes the change.
- **Other.** `agent-skill/README.md` rewritten to list the actual files and the video link; `evidence/FR-07/FR07_Duplicate_Runner_Result.png.png` renamed to `.png`.

