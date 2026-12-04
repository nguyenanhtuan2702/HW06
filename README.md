# HW06 — API Testing

**Student:** Nguyễn Anh Tuấn  
**Student ID:** 23120184  
**Class:** Kiểm thử phần mềm — CQ2023/31  
**Assignment:** HW06-AI — API Testing  
**Repository:** https://github.com/nguyenanhtuan2702/HW06

This repository contains the HW06 API-testing deliverables: test cases, Postman collection, Newman reports, CI workflow, bug reports, AI audit and evidence. Never replace missing evidence with a fabricated result.

## Selected feature set

| Pool | Feature | Requirement | Status |
|---|---|---|---|
| A | Product Listing / Search | FR-05 | `GET /api/products`; optional `search` query |
| B | Shopping Cart | FR-07 | `GET /api/cart`, `POST /api/cart`; Bearer JWT |
| C | Category Management | FR-14 | `GET/POST/PUT/DELETE /api/categories`; JWT and admin role for mutations |

**Important:** Confirm that no other member of your group selected the same three APIs. The assignment requires one feature from each of Pools A, B, and C. Do not assume endpoint paths, response fields, status codes, or undocumented business rules; derive them from the SUT specification and actual behavior.

## Test summary

Source: `reports/newman/HW06_Full_Collection_20261203.html` (Newman 6.2.3, isolated local SUT at `http://localhost:3301`) and `test-cases/HW06_Test_Cases.xlsx`.

| API | AI-generated | Student-added | Total | Executed | Passed | Failed | Bugs |
|---|---:|---:|---:|---:|---:|---:|---:|
| FR-05 `GET /api/products` | 35 | 5 | 40 | 40 | 36 | 4 | 2 |
| FR-07 `GET/POST /api/cart` | 35 | 10 | 45 | 45 | 19 | 26 | 5 |
| FR-14 `/api/categories` | 35 | 5 | 40 | 40 | 23 | 17 | 5 |
| **Total (3 APIs)** | **105** | **20** | **125** | **125** | **78** | **47** | **12** |

FR-07 student-added cases: 5 earlier manual cases plus 5 extension cases. Bug details: `docs/BUG_REPORTS.md`; GitHub Issues #204–#215 on https://github.com/nguyenanhtuan2702/eshop-sut/issues.

## Self-assessment

| No. | Criteria | Grade | Self-assessed grade |
|---|---|---:|---:|
| 1 | API 1 (FR-05) — full pipeline (generate + audit + extend + execute + bugs) | 30 | 28 |
| 2 | API 2 (FR-07) — full pipeline | 30 | 29 |
| 3 | API 3 (FR-14) — full pipeline | 30 | 28 |
| 4 | Agent Skills (AI-driven test generator) | 10 | 10 |
| | **Total** | **100** | **95** |

## Suggested workflow

1. Confirm that no other group selected the same three APIs.
2. The workbook contains at least 35 AI candidate cases and five original-case proposals per API; FR-07 has five additional extension cases.
3. Proposed case verdicts and rationales are recorded in the workbook; the student accepted them as a batch KEEP decision on 2026-12-03.
4. Done: all 125 cases are executed from the committed collection (78 PASS / 47 FAIL); review the corrected oracles in `docs/report.md` §4.
5. Done: GitHub Issues #204–#215 on `nguyenanhtuan2702/eshop-sut`, screenshots in `evidence/bugs/`.
6. Done: GitHub Actions pass/fail sample runs (`docs/CI_CD_REPORT.md`, `evidence/ci/`).
7. Done: Agent Skill diagram `agent-skill/diagram.png`, drawn by the student in Lucidchart.
8. Complete the student identity/repository fields, review the AI Critique draft, update commit/run links, and prepare the final submission ZIP.

## Folder guide

- `docs/`: main report, AI audit, AI Critique, bug reports, API case audits, CI/CD report and commit log (Markdown + PDF).
- `test-cases/`: Excel workbook with API cases and a summary sheet.
- `postman/`: exported collection and local environment files.
- `scripts/`: local Newman runner helper and the CI regression-suite generator.
- `.github/workflows/`: GitHub Actions workflow that starts the SUT on the runner and runs the Newman regression suite.
- `reports/newman/`: actual Newman HTML reports.
- `evidence/`: genuine screenshots for header verification, CI runs and bugs.
- `agent-skill/`: Agent Skill pseudocode, diagram and demonstration output.
- `.github/skills/api-test-generator/`: the Agent Skill (`SKILL.md`) in the Copilot project-skills location.
- `issues/`: bug report template.

## Before publishing the repository

- Check the SUT specification and actual endpoints.
- Do not commit passwords, access tokens, private environment files, or personal secrets.
- Do not fabricate test execution, bugs, screenshots, CI runs, or AI interactions.
- Add the public GitHub repository URL and final report/PDF to your submission materials.
