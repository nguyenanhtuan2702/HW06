# HW06 – API Testing Report

## 1. General Information

- Student ID: 23120184
- Student name: TODO
- Course / class: TODO
- Public GitHub repository: TODO
- SUT repository: https://github.com/ttbhanh/eshop-sut
- Execution environment (OS, runtime, SUT URL): TODO

## 2. API Selection

| Pool | Feature | FR | HTTP method | Endpoint | Reason for selection |
|---|---|---|---|---|---|
| A | Product Listing / Search | FR-05 | TODO | TODO — copy from specification | TODO |
| B | Shopping Cart | FR-07 | TODO | TODO — copy from specification | TODO |
| C | Category Management | FR-14 | TODO | TODO — copy from specification | TODO |

Confirm the selected API set is not duplicated by another group member.

## 3. Test Design and AI Generation

### 3.1 FR-05 — Product Listing / Search
- Specification references: TODO
- Parameters and domains: TODO
- AI generation steps/prompts: see `AI_AUDIT.md`
- Generated test-case count (target ≥35): TODO

### 3.2 FR-07 — Shopping Cart
- Specification references: TODO
- Parameters and domains: TODO
- State transitions / state-dependent behavior: TODO
- AI generation steps/prompts: see `AI_AUDIT.md`
- Generated test-case count (target ≥35): TODO

### 3.3 FR-14 — Category Management
- Specification references: TODO
- Parameters and domains: TODO
- Authorization requirements: TODO
- AI generation steps/prompts: see `AI_AUDIT.md`
- Generated test-case count (target ≥35): TODO

## 4. Human Audit

For every AI-generated case, record `VALID`, `INVALID`, or `INCOMPLETE`, explain why, and document corrections. See the test-case workbook and `AI_AUDIT.md`.

## 5. Original Test Cases

Add at least five original cases for each API. Explain why the AI missed each case (prompt quality, model limitation, or API characteristics).

## 6. Test Execution

- Tool and version: TODO
- Postman collection path: `postman/HW06_Collection.json`
- Environment: TODO
- `X-Student-Id` pre-request script and verification screenshot: `evidence/pre-request/`
- Newman command: TODO
- Newman HTML report: `reports/newman/`
- Execution summary: TODO

| API | Defined | Executed | Passed | Failed | Blocked | Not run |
|---|---:|---:|---:|---:|---:|---:|
| FR-05 | TODO | TODO | TODO | TODO | TODO | TODO |
| FR-07 | TODO | TODO | TODO | TODO | TODO | TODO |
| FR-14 | TODO | TODO | TODO | TODO | TODO | TODO |
| **Total** | **TODO** | **TODO** | **TODO** | **TODO** | **TODO** | **TODO** |

## 7. Bugs Found

Report only reproducible bugs. For each bug, include steps to reproduce, expected result, actual result, severity, evidence screenshot, and GitHub Issue URL. If no genuine bug is found, state that accurately.

## 8. Postman Features Used

List only features actually used (e.g. workspaces, collections, variables, environments, pre-request scripts, test scripts, Collection Runner/data files, monitors, mock servers).

## 9. CI/CD Integration

Summarize workflow configuration and link to the two required sample commits/runs:
- Passing run (all API test cases pass): TODO
- Failing run (at least one test fails): TODO

See `CI_CD_REPORT.md` and `evidence/ci/`.

## 10. Agent Skill — AI-driven API Test Generator

- Design overview: TODO
- Self-drawn diagram: `agent-skill/diagram.png`
- Pseudocode: `agent-skill/pseudocode.md`
- Demonstration video (optional): TODO

## 11. Limitations and Lessons Learned

TODO

## 12. References

- EShop SUT repository and API specification: https://github.com/ttbhanh/eshop-sut
- Course materials: TODO
