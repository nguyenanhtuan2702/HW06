# CI/CD Report

## 1. Pipeline overview

| Item | Value |
|---|---|
| Platform | GitHub Actions, repository https://github.com/nguyenanhtuan2702/HW06 |
| Workflow file | `.github/workflows/api-tests.yml` (workflow name *HW06 API Tests*) |
| Triggers | `push`, `pull_request`, `workflow_dispatch` |
| Runner | `ubuntu-latest`, Node.js 20 |
| SUT | `ttbhanh/eshop-sut` pinned to commit `85af3ba875c88283615e22cb108f13e2fccaf0e9`, started on the runner at `http://localhost:3000` (fresh seeded database on every run) |
| Test runner | Newman with `cli` and `htmlextra` reporters |
| Collection run by CI | `postman/HW06_CI_Regression.json` |
| Inputs | Repository variable `STUDENT_ID`; repository secrets `ADMIN_EMAIL`, `ADMIN_PASSWORD` (seeded SUT admin account) |
| Output | Artifact `newman-html-report` (`reports/newman/newman-report.html`, sensitive data skipped), uploaded even when tests fail |

## 2. Pipeline configuration

Steps of the `newman` job:

1. **Checkout HW06 tests** — this repository.
2. **Checkout EShop SUT** — the official SUT repository at the pinned commit, into `eshop-sut/`.
3. **Setup Node.js** — Node 20.
4. **Validate required configuration** — fails early if `STUDENT_ID`, `ADMIN_EMAIL` or `ADMIN_PASSWORD` is missing.
5. **Install and start the SUT backend** — `npm ci`, start `node server.js` in the background, wait until `GET /api/categories` answers.
6. **Install Newman and HTML reporter**.
7. **Run API regression collection** — `newman run postman/HW06_CI_Regression.json` with `baseUrl`, `studentId`, `adminEmail`, `adminPassword` passed as `--env-var`. The collection-level pre-request script adds `X-Student-Id: 23120184` to every request, and the log shows it.
8. **Upload Newman report** — always runs.

Because the SUT runs on the runner itself, the Newman hostname is `localhost`, which the assignment accepts. No credential is stored in the repository: admin credentials are GitHub secrets, and the HTML report skips request/response data.

### Regression suite

The full collection `postman/HW06_Collection.json` has 125 cases. 47 of them fail because of 12 genuine SUT bugs (`docs/BUG_REPORTS.md`), so the full collection can never be green while the SUT is unchanged. The CI suite is therefore a **regression suite**: the smoke folder plus the 78 cases that passed in the reference run `reports/newman/HW06_Full_Collection_20261203.*`. It is generated, not hand-edited:

```
node scripts/build-ci-regression.js                    # regression suite
node scripts/build-ci-regression.js --include <CaseID> # add a known-failing case on purpose
```

A green pipeline means that nothing that worked in the reference run has broken. The known-bug cases stay in the full collection, the workbook, and the bug reports.

## 3. Demonstration runs

### Passing run

| Item | Value |
|---|---|
| Sample commit | [`014312c`](https://github.com/nguyenanhtuan2702/HW06/commit/014312c0191be1f79daeefd3163f895eeab0c19f) — *CI: run SUT on the runner and execute the passing regression suite* |
| Workflow run | [#13 (run 47138102110)](https://github.com/nguyenanhtuan2702/HW06/actions/runs/47138102110) — **Success** |
| Newman result | 181 requests, 83 test scripts, **199 assertions, 0 failed** (smoke + 78 cases) |
| Screenshots | `evidence/ci/pass/CI_Pass_Run_Summary.png`, `CI_Pass_Job_Steps.png`, `CI_Pass_Newman_Report_Summary.png` |
| Raw evidence | `evidence/ci/pass/CI_Pass_Newman_Log.txt` (Newman step log from the run), `CI_Pass_Newman_Report.html` (the run's artifact) |

### Failing run

| Item | Value |
|---|---|
| Sample commit | [`884ce8e`](https://github.com/nguyenanhtuan2702/HW06/commit/884ce8e40fe9cdb64022091b4c01406975812d65) — *CI demo: add one known-failing case to the regression suite* |
| Change | The suite was regenerated with `--include TC_FR07_DUPLICATE_001`, which adds exactly one case. It is a known failure: BUG-03, adding the same product twice creates a second cart row. |
| Workflow run | [#14 (run 47138317711)](https://github.com/nguyenanhtuan2702/HW06/actions/runs/47138317711) — **Failure** at *Run API regression collection* |
| Newman result | 186 requests, 84 test scripts, **201 assertions, 1 failed**: `TC_FR07_DUPLICATE_001: product 2 appears once with quantity 3 (FR-07)` |
| Screenshots | `evidence/ci/fail/CI_Fail_Run_Summary.png`, `CI_Fail_Job_Steps.png`, `CI_Fail_Newman_Report_Summary.png` |
| Raw evidence | `evidence/ci/fail/CI_Fail_Newman_Log.txt`, `CI_Fail_Newman_Report.html` |

The next commit regenerates the suite without `--include`, which restores the content of the passing commit, so `main` is green again.

## 4. Notes

- The run-page screenshots were taken with headless Chrome while signed out, so GitHub hides the step logs ("Sign in to view logs"). The Newman results are shown by the report screenshots and by the log text files, which were downloaded from the same runs with `gh run view --log` and `gh run download`.
- GitHub shows a warning that `actions/checkout@v4` and `actions/setup-node@v4` target Node.js 20 and are run on Node.js 24. It does not affect the tests.
- Earlier runs (before commit `014312c`) all stopped at the configuration check because no SUT URL was configured. Newman did not run in them.
