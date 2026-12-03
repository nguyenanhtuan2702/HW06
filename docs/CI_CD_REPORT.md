# CI/CD Report — Current Status

## 1. Pipeline Overview

- Platform: GitHub Actions
- Workflow file: `.github/workflows/api-tests.yml`
- Triggers: `push`, `pull_request`, and `workflow_dispatch`
- Runner/runtime: GitHub-hosted Ubuntu; Node.js 20
- Newman: installed globally with `newman-reporter-htmlextra` during the job
- Collection: `postman/HW06_Collection.json`; request URLs use the collection `{{baseUrl}}` variable.
- Inputs: repository variables `BASE_URL` and `STUDENT_ID`; the URL must be reachable from the GitHub-hosted runner.

## 2. Pipeline Configuration

The workflow runs Newman with CLI and HTML-extra reporters, supplies `baseUrl` and `studentId` as environment variables, omits sensitive request/response data from the HTML report, and includes collection console logs. It uploads `reports/newman/newman-report.html` even when the test step fails. The collection uses the `baseUrl` environment variable rather than hard-coding the local host.

**Important limitation:** the workflow does not start or deploy the SUT. `BASE_URL` must identify a running, network-accessible test instance. The local value `http://localhost:3000` only works when the SUT is running on the same machine as Newman; it will not refer to a developer's computer from a GitHub-hosted runner. Configure repository variables before expecting a successful hosted run. Do not place a JWT, password, or other credential in the collection or logs.

## 3. Required Demonstration Runs

### Passing run
- Commit SHA / link: **Not recorded**
- Workflow run link: **Not recorded**
- Expected result: all API test cases pass
- Screenshot: **Not present** in `evidence/ci/pass/`

### Failing run
- Commit SHA / link: **Not recorded**
- Workflow run link: **Not recorded**
- Which test was intentionally made to fail: **Not recorded**
- Screenshot: **Not present** in `evidence/ci/fail/`

## 4. Notes

The expanded collection was run against a fresh isolated local SUT with Newman. `reports/newman/HW06_Newman_All_APIs_20261203.html` records 25 requests and 33 assertions, with three failures:

- FR-07 duplicate-product assertion: GET returned two rows for product ID 2 instead of one row with quantity 3.
- FR-14 category PUT with a regular-user JWT returned 200 instead of 403.
- FR-14 category DELETE with a regular-user JWT returned 200 instead of 403.

The role probes used a non-existent category ID, so no seeded category was changed or deleted. The collection-level pre-request script ran for all 25 requests and logged `X-Student-Id: 23120184`. `HW06_Newman_All_APIs_20261203.json` is a sanitized summary derived from Newman’s JSON reporter output; `HW06_Newman_All_APIs_20261203.log` preserves the CLI output. HTML omits sensitive request/response data, and the JSON summary omits headers, bodies, and environment values. These are local Newman artifacts, not GitHub Actions runs.

The updated Postman Desktop collection was imported as `HW06 - API Testing Copy`, preserving the existing collection; the FR-05 and FR-14 folders and the collection-level pre-request script are visible in the copy. The Desktop Console screenshot `evidence/pre-request/X-Student-Id-Console.png` remains **PENDING_HUMAN** because the available Computer Use interface could not capture/save the Console view after a request ran. Positive FR-14 admin-only CRUD tests are not included because no admin credential is stored in the collection; do not add one to source-controlled files.

No CI run, sample commit, or screenshot has been invented. The passing and failing GitHub Actions demonstrations remain incomplete until the workflow is run against the intended SUT and its genuine run links/screenshots are added.

Separate local Newman artifacts are available for each selected feature: FR-05 (2 requests, 3 assertions, 0 failures), FR-07 (14 requests, 21 assertions, 1 failure), and FR-14 (13 requests, 17 assertions, 2 failures). These per-feature runs used an isolated local SUT and are not GitHub Actions evidence; the required hosted passing and failing demonstrations remain pending.
