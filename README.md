# HW06 – API Testing (Starter Workspace)

**Student ID:** 23120184  
**Assignment:** HW06-AI — API Testing  
**Course:** Software Testing / API Testing

This repository is a starter workspace for the individual HW06 assignment. It contains templates and a suggested folder structure; it is **not a completed submission**. Replace every TODO and attach only evidence produced by your own execution.

## Selected feature set (proposed)

| Pool | Feature | Requirement | Status |
|---|---|---|---|
| A | Product Listing / Search | FR-05 | Proposed — verify endpoint and behavior in the official `api_specification.md` |
| B | Shopping Cart | FR-07 | Proposed — verify endpoint and behavior in the official `api_specification.md` |
| C | Category Management | FR-14 | Proposed — verify admin authorization and endpoint in the official `api_specification.md` |

**Important:** Confirm that no other member of your group selected the same three APIs. The assignment requires one feature from each of Pools A, B, and C. Do not assume endpoint paths, response fields, status codes, or undocumented business rules; derive them from the SUT specification and actual behavior.

## Suggested workflow

1. Clone and run the EShop SUT locally. Read its `api_specification.md` and confirm the three selected APIs.
2. Generate at least 35 test cases per API through a step-by-step AI-assisted process.
3. Audit every AI-generated test case as `VALID`, `INVALID`, or `INCOMPLETE`, with reasoning and corrections.
4. Add at least five original test cases per API and explain what the AI missed.
5. Execute the collection with Postman + Newman (or an allowed alternative). Every request must carry `X-Student-Id: 23120184`.
6. Record genuine bugs only. Attach real screenshots to GitHub Issues.
7. Configure CI/CD and preserve evidence of one passing run and one failing run, associated with sample commits.
8. Complete the Agent Skill design. The diagram must be drawn by you; do not submit an AI-generated diagram.
9. Finish the report, AI Audit Report, 200–300-word AI Critique, Git commit log, and submission ZIP.

## Folder guide

- `docs/`: main report, AI audit, AI critique and CI/CD report templates.
- `test-cases/`: Excel workbook template with 40 reserved rows per API and a summary sheet.
- `postman/`: place the exported Postman collection and your environment files here.
- `scripts/`: local Newman runner helper.
- `.github/workflows/`: starter GitHub Actions workflow; it skips until a collection file exists.
- `reports/newman/`: actual Newman HTML reports.
- `evidence/`: genuine screenshots for header verification, CI runs and bugs.
- `agent-skill/`: pseudocode and instructions for your self-drawn diagram.
- `issues/`: bug report template.

## Before publishing the repository

- Check the SUT specification and actual endpoints.
- Do not commit passwords, access tokens, private environment files, or personal secrets.
- Do not fabricate test execution, bugs, screenshots, CI runs, or AI interactions.
- Add the public GitHub repository URL and the final report/PDF to your submission materials.
