# AI Audit Report — HW06 API Testing (FR-07 Shopping Cart)

**Student ID:** 23120184  
**Assignment:** HW06 — API Testing  
**Feature in this audit:** FR-07 — Shopping Cart  
**Audit coverage:** AI-assisted analysis, test design, test-case generation, human-audit support, Postman guidance, and test-case workbook preparation for FR-07.

> **Important record-keeping note:** This report is reconstructed from the saved conversation and the generated artifacts available at the time of preparation. Where the conversation contains only a short continuation instruction, it is recorded as such. Reproducible prompt templates are identified as templates and are not presented as verbatim prompts. Exact interaction times were not retained in the saved artifacts and are therefore marked **Not captured** rather than estimated.

---

## 1. AI Usage Declaration

I used AI tools to assist with the following HW06 activities for FR-07 — Shopping Cart:

- Analyze the EShop API specification and identify documented behavior, request fields, authentication requirements, and specification gaps.
- Apply test-design techniques: Equivalence Partitioning, Boundary Value Analysis, Security Testing, and Response Schema Validation.
- Generate 35 candidate API test cases for FR-07.
- Support human review of the 35 generated cases and prepare a draft audit classification.
- Explain and guide manual Postman request setup and execution. The student executed the requests and supplied the screenshots/results; AI did not execute Postman on the student's machine.
- Prepare and update Excel test-case workbooks using the test data and execution observations supplied in the conversation.
- Prepare and execute an FR-07 student-extension task to identify five genuinely additional student-designed test cases, then review and document the resulting artifacts.

The student remains responsible for reviewing the original requirements, approving or correcting AI-generated content, executing the tests, capturing genuine evidence, and making the final submission decisions.

### AI tools used / planned

| Tool | Use status | Purpose |
|---|---|---|
| ChatGPT (OpenAI) | Used | Requirements analysis, test-design analysis, test-case generation, audit-draft assistance, Postman guidance, and workbook/report preparation |
| GitHub Copilot Chat / Copilot SDK in VS Code | Used | Reviewed the FR-07 suite and implementation, identified coverage gaps, generated five student-added test designs, updated the workbook, and prepared audit/report files |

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

This output is explicitly a **draft for student review**. It is not the student's final human review until the student reads each case, confirms or changes the verdict and rationale, and records those decisions. The 35 AI-generated cases remain `NOT RUN`; no Actual Result or evidence was fabricated.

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

The student should check workbook integrity, all 40 rows, formulas/summary, case IDs, verdicts, execution statuses, and evidence references. The 26 VALID / 9 INCOMPLETE draft classification is subject to student approval.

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
| Status | Prompt preparation completed; the same extension task was subsequently executed by GitHub Copilot Chat/Copilot SDK in VS Code and is logged below. |

**Human review / disposition**

The original output identifies a prepared prompt, while actual execution was completed in a separate Copilot Chat/Copilot SDK interaction. The saved output and workbook update must still be reviewed by the student.

---

### Interaction FR07-STUDENT-EXTENSION-01 — Execute Student Extension

| Field | Record |
|---|---|
| AI tool | GitHub Copilot Chat / Copilot SDK in VS Code |
| Date | 2026-12-03 |
| Time | Not captured |
| Task | Inspect the existing FR-07 suite and implementation, replace the unsuitable SQL-oriented case, design exactly five additional test cases, update the Excel workbook, and create audit/report artifacts |
| Actual task prompt | A full copy of the user-supplied task was attached as `Pasted text #1.txt`. It instructed repository inspection, coverage-gap comparison, exactly five original cases, security/state-transition coverage, traceable oracles, workbook updates, and anti-fabrication controls |
| Inputs | FR-07 AI-01 through AI-07 documents, `HW06_Test_Cases.xlsx`, `api_specification.md`, `README.md`, and `eshop-sut/backend/server.js` |
| Output artifacts | `docs/FR07/AI_08_FR07_Student_Added_Test_Cases.md`, `docs/FR07/AI_AUDIT_ENTRY_FR07_STUDENT_EXTENSION.md`, and `test-cases/HW06_Test_Cases.xlsx` |

**Actual AI output summary**

Copilot produced `STU_FR07_001` through `STU_FR07_005` and added five rows to the workbook. It kept execution fields as `NOT RUN`, actual results as `NOT EXECUTED`, and evidence as `PENDING`. The first workbook/report draft used a SQL-oriented name case; subsequent human review identified it as unsuitable for the Cart implementation, so the case was replaced with a User-ID/ownership-spoofing test.

**Human review / disposition**

The student accepts STU-001, STU-003, STU-004, and STU-005 as proposed and STU-002 in its corrected ownership-spoofing form. Each case still requires student approval and genuine Postman execution. No PASS/FAIL or screenshot claim is created by this audit entry.

---

## 3. Output Artifact Inventory

| Artifact | Purpose | Status / note |
|---|---|---|
| `docs/FR07/AI_01_FR07_Specification_Analysis.md` | Specification analysis | Created; review against current group repository version |
| `docs/FR07/AI_02_FR07_Equivalence_Partitioning.md` | Equivalence classes | Created; 49 partitions are not 49 test cases |
| `docs/FR07/AI_03_FR07_Boundary_Value_Analysis.md` | Boundary-value analysis | Created; most numeric/string limits are exploratory because no formal bounds were found in the cited section |
| `docs/FR07/AI_04_FR07_Security_Testing.md` | Security analysis and scenario design | Created; some checks require UI or source-code inspection |
| `docs/FR07/AI_05_FR07_Response_Schema_Validation.md` | Response observations and candidate schema checks | Created; observed responses are not automatically normative schemas |
| `docs/FR07/AI_06_FR07_AI_Generated_Test_Cases.md` | 35 AI-generated candidate tests | Created; 35 cases remain candidates pending student audit/execution |
| `docs/FR07/AI_07_FR07_Human_Audit_Draft.md` | Draft human audit of 35 AI cases | Created; AI-assisted draft, not final student approval |
| `test-cases/HW06_Test_Cases_FR07_5_Manual_plus_35_AI.xlsx` | Five manual + 35 AI cases | Created |
| `test-cases/HW06_Test_Cases_FR07_5_Manual_plus_35_AI_Audited.xlsx` | Workbook with draft verdicts/rationales | Created; student review required |
| `docs/FR07/AI_AUDIT_ENTRY_FR07_AI06.md` | AI-06 prompt/output record | Created |
| `docs/FR07/AI_AUDIT_ENTRY_FR07_HUMAN_AUDIT.md` | AI-assisted human-audit entry | Created |
| `docs/FR07/AI_08_FR07_Student_Added_Test_Cases.md` | Five student-designed FR-07 additions | Created; student review and execution remain required |
| `docs/FR07/AI_AUDIT_ENTRY_FR07_STUDENT_EXTENSION.md` | Copilot student-extension prompt/output audit | Created |
| `test-cases/HW06_Test_Cases.xlsx` | Workbook containing manual, 35 AI, and five student-added FR-07 cases | Updated; reopen integrity checked |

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
- Copilot's five-case extension design was completed and logged; the test cases themselves have not been executed.

---

## 6. Final Audit Status (Current)

| Activity | Status |
|---|---|
| FR-07 specification analysis | Completed; student verification required |
| Equivalence Partitioning | Completed; student verification required |
| Boundary Value Analysis | Completed; exploratory bounds must remain labelled |
| Security Testing analysis | Completed; UI/source checks remain where applicable |
| Response Schema Validation analysis | Completed; response schemas are partly observational |
| 35 AI candidate tests generated | Completed as candidate designs |
| AI-assisted audit of 35 tests | Draft completed: 26 VALID, 0 INVALID, 9 INCOMPLETE |
| Five manual Postman cases | Student executed; screenshots/results supplied in conversation |
| Five additional student-designed cases beyond the 35 AI cases | Completed as designs: STU_FR07_001 through STU_FR07_005 |
| Copilot execution for student extension | Completed; Copilot SDK/VS Code artifact and prompt record are logged |
| Execution of all 35 AI-generated tests | Not yet completed |
| Newman report and CI/CD evidence | Not covered by this FR-07 audit log yet |

---

## 7. Declaration for Final Submission

This report documents the AI assistance used during the FR-07 portion of HW06 based on the available conversation and saved artifacts. It includes explicit limitations where exact prompts or timestamps were not retained. All AI-generated analyses, candidate test cases, and audit classifications require student review. No unexecuted test result, screenshot, Copilot output, or exact timestamp is claimed as genuine evidence.
