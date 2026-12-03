# AI Audit Entry - FR-07 Student Extension

- **AI tool used:** Copilot SDK in VS Code
- **Date of use:** 2026-12-03
- **Time:** Exact interaction time not captured
- **Feature:** FR-07 Shopping Cart

## Prompt/task description

The actual task supplied in the VS Code chat was the full extension assignment in `Pasted text #1.txt`. Its core instructions were:

> Act as a Senior QA Engineer for API testing and software test design. Complete only the EXTEND phase for FR-07. Inspect existing AI-generated test cases and the actual workbook; do not simply generate five random tests; identify genuine coverage gaps and explain why the AI did not generate each case.
>
> Inspect assignment requirements, FR-07 documents, the latest workbook, the EShop API specification/SRS, and relevant backend cart routes. Compare every existing AI case and every manual case before proposing a new test.
>
> Design exactly five cases with IDs `STU_FR07_001` through `STU_FR07_005`, with at least two security tests and at least two state-transition/state-consistency tests. Use only existing endpoints. Leave actual results, execution status, and evidence pending.
>
> Separate explicit requirements, implementation-based oracles, and unspecified behavior. Create `AI_08_FR07_Student_Added_Test_Cases.md`, add five workbook rows, and create an AI audit entry. Preserve existing workbook content and formulas.

The saved prompt source is the attached file `Pasted text #1.txt`; the bullets above summarize the complete task without changing its requirements.

## Input documents

- `docs/FR07/AI_01_FR07_Specification_Analysis.md`
- `docs/FR07/AI_02_FR07_Equivalence_Partitioning.md`
- `docs/FR07/AI_03_FR07_Boundary_Value_Analysis.md`
- `docs/FR07/AI_04_FR07_Security_Testing.md`
- `docs/FR07/AI_05_FR07_Response_Schema_Validation.md`
- `docs/FR07/AI_06_FR07_AI_Generated_Test_Cases.md`
- `docs/FR07/AI_07_FR07_Human_Audit_Draft.md`
- `test-cases/HW06_Test_Cases.xlsx`
- `eshop-sut/api_specification.md`
- `eshop-sut/README.md`
- `eshop-sut/backend/server.js`
- `eshop-sut/backend/database.js`

## Summary of AI output

The extension run generated five designed cases:

- `STU_FR07_001`: Positive price tampering.
- `STU_FR07_002`: Client-supplied User ID / ownership spoofing, replacing the initial unsuitable SQL-oriented-name proposal.
- `STU_FR07_003`: Repeated same-ID POST with conflicting metadata.
- `STU_FR07_004`: Cart consistency after logout and re-login.
- `STU_FR07_005`: Missing `price` field, distinct from explicit `price: null`.

The report and workbook keep execution and evidence fields pending. The ownership-spoofing case is classified as a Mass Assignment / authorization-boundary test. Extra-field handling and exact status/response behavior are marked `NEEDS CLARIFICATION`.

## Proposed human-review disposition

- STU-001 retained.
- STU-002 changed from SQL-oriented text to ownership spoofing because the Cart implementation stores the POST body and derives the owner from `req.user.id`; SQL-like text does not prove SEC-05 parameterization.
- STU-003 retained.
- STU-004 retained.
- STU-005 retained.
- The student selected “Giữ hết đề xuất” on 2026-12-03, accepting all five KEEP recommendations as a batch. No individual case edits were requested; genuine Postman execution remains required.

## Limitations

- No student-designed test was executed by Copilot.
- `NOT RUN`, `NOT EXECUTED`, and `PENDING` are not claims of runtime outcome.
- Exact status/response behavior is not invented where the source is unspecified.
- SEC-05 is not claimed to be demonstrated by the replacement STU-002 case.

## Output files

- `docs/FR07/AI_08_FR07_Student_Added_Test_Cases.md`
- `docs/FR07/AI_AUDIT_ENTRY_FR07_STUDENT_EXTENSION.md`
- `test-cases/HW06_Test_Cases.xlsx`
