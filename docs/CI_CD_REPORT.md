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

- Inputs now also include repository **secrets** `ADMIN_EMAIL` and `ADMIN_PASSWORD` (the SUT's seeded admin account), passed to Newman as `adminEmail`/`adminPassword`. They are needed by the admin login in `00 - Smoke Tests` and by the FR-14 admin cases. Do not put them in repository variables or in the collection.
- Every workflow run so far (for example the run for commit `691a2da`) stopped at *Validate required configuration* because `BASE_URL` and `STUDENT_ID` are not set; Newman has never run on GitHub Actions.
- The current collection has one request per workbook case. Its latest local run (`reports/newman/HW06_Full_Collection_20261203.*`, isolated SUT at `http://localhost:3301`) has 47 failing cases caused by 12 genuine SUT bugs (`docs/BUG_REPORTS.md`). A run of the full collection therefore cannot be all-passing while the SUT is unchanged. For the required **all-passing** sample commit, the workflow must run a subset that the current SUT passes (for example `--folder` on a regression folder of passing cases); the **one-failing** sample commit then changes a single assertion or adds one known-failing case. This choice is still open.
- The workflow does not start the SUT. A GitHub-hosted runner cannot reach `localhost` on the developer's machine. One option is to check out `ttbhanh/eshop-sut` in the job, start `backend/server.js` on the runner, and set `baseUrl=http://localhost:3000`; this keeps the Newman hostname at `localhost`, which the assignment accepts.
- Local Newman reports are not GitHub Actions evidence. No CI run, sample commit, or screenshot has been invented.
