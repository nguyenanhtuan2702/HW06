# Postman Assets

The current Postman collection is `HW06_Collection.json`. Its request URLs use the `baseUrl` variable so the same collection can target a local or hosted SUT.

1. Select the local environment or create a private environment from `environments/local.template.json`.
2. Set `baseUrl`, `studentId`, and a valid `token` locally; do not commit credentials.
3. The collection-level pre-request script reads `studentId`, sets `X-Student-Id`, and logs its value. Confirm the script is present in the Postman Desktop collection and verify the header in the Postman Console before capturing `evidence/pre-request/X-Student-Id-Console.png`.
4. Use a valid Bearer JWT only for authenticated requests. Do not include passwords or JWT values in screenshots or reports.
5. Keep assertions limited to documented requirements or explicitly labelled observations.
6. Run Newman only against an intended test SUT; record the actual command, result, and generated report.

The collection contains separate FR-05 product-search, FR-14 category/authentication, and FR-07 test folders. The FR-05 folder currently has two search requests; its baseline listing request is in `00 - Smoke Tests`. The FR-14 folder has nine category requests and depends on the earlier smoke-login request for regular-user-JWT checks. FR-07 has positive, validation, security, and state-transition folders. These are selected executable requests, not all 35 AI candidates per API. Positive FR-14 admin CRUD requests are not included because the collection must not store admin credentials.

The updated collection was imported into Postman Desktop as `HW06 - API Testing Copy`, preserving the existing collection. The FR-05, FR-14, and FR-07 folders and collection-level script are present in that copy. Dedicated local Newman reports are saved under `reports/newman/FR05_Newman_20261203.*`, `FR07_Newman_20261203.*`, and `FR14_Newman_20261203.*`. These reports do not replace genuine Desktop screenshots. The X-Student-Id Console screenshot remains pending because this interface can observe the Postman window but cannot save a screenshot to the repository evidence path.

The GitHub Actions workflow reads `BASE_URL` and `STUDENT_ID` repository variables. A GitHub-hosted runner cannot reach a developer's `localhost`; configure a reachable test SUT before running CI.

Do not commit a real token or password. The `.gitignore` excludes private local environment files.
