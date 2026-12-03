# HW06 — API Testing (Work in Progress)

**Student ID:** 23120184  
**Assignment:** HW06-AI — API Testing  
**Course:** Software Testing / API Testing

This repository contains the HW06 API-testing deliverables in progress. It is **not a completed submission**: human approval, execution, CI evidence, and student-only artifacts remain. Never replace missing evidence with a fabricated result.

## Selected feature set (proposed)

| Pool | Feature | Requirement | Status |
|---|---|---|---|
| A | Product Listing / Search | FR-05 | `GET /api/products`; optional `search` query |
| B | Shopping Cart | FR-07 | `GET /api/cart`, `POST /api/cart`; Bearer JWT |
| C | Category Management | FR-14 | `GET/POST/PUT/DELETE /api/categories`; JWT and admin role for mutations |

**Important:** Confirm that no other member of your group selected the same three APIs. The assignment requires one feature from each of Pools A, B, and C. Do not assume endpoint paths, response fields, status codes, or undocumented business rules; derive them from the SUT specification and actual behavior.

## Suggested workflow

1. Confirm that no other group selected the same three APIs.
2. The workbook contains at least 35 AI candidate cases and five original-case proposals per API; FR-07 has five additional extension cases.
3. Proposed case verdicts and rationales are recorded in the workbook; the student accepted them as a batch KEEP decision on 2026-12-03.
4. Execute the approved cases with Postman/Newman and keep every actual result/evidence genuine.
5. Confirm reproducible bugs against requirements before creating GitHub Issues.
6. Configure a reachable `BASE_URL` and run the GitHub Actions pass/fail demonstrations.
7. Draw the Agent Skill diagram yourself; the supplied pseudocode is a design aid only.
8. Complete the student identity/repository fields, review the AI Critique draft, update commit/run links, and prepare the final submission ZIP.

## Folder guide

- `docs/`: main report, AI audit, AI Critique draft, API case audits, and CI/CD status.
- `test-cases/`: Excel workbook with API cases and a summary sheet.
- `postman/`: exported collection and local environment files.
- `scripts/`: local Newman runner helper.
- `.github/workflows/`: GitHub Actions Newman workflow; it requires a reachable SUT URL in repository variables.
- `reports/newman/`: actual Newman HTML reports.
- `evidence/`: genuine screenshots for header verification, CI runs and bugs.
- `agent-skill/`: pseudocode and instructions for your self-drawn diagram.
- `issues/`: bug report template.

## Before publishing the repository

- Check the SUT specification and actual endpoints.
- Do not commit passwords, access tokens, private environment files, or personal secrets.
- Do not fabricate test execution, bugs, screenshots, CI runs, or AI interactions.
- Add the public GitHub repository URL and final report/PDF to your submission materials.
