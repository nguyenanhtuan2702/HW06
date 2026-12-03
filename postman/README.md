# Postman Assets

The current Postman collection is `HW06_Collection.json`. Its request URLs use the `baseUrl` variable so the same collection can target a local or hosted SUT.

1. Select the local environment or create a private environment from `environments/local.template.json`.
2. Set `baseUrl`, `studentId`, and a valid `token` locally; do not commit credentials.
3. The collection-level pre-request script reads `studentId`, sets `X-Student-Id`, and logs its value. Confirm the script is present in the Postman Desktop collection and verify the header in the Postman Console before capturing `evidence/pre-request/X-Student-Id-Console.png`.
4. Use a valid Bearer JWT only for authenticated requests. Do not include passwords or JWT values in screenshots or reports.
5. Keep assertions limited to documented requirements or explicitly labelled observations.
6. Run Newman only against an intended test SUT; record the actual command, result, and generated report.

The collection contains separate FR-05 product-search and FR-14 category/authentication folders, plus FR-07 tests. Run the full collection from the top: the FR-14 regular-user role checks use the user JWT created by the earlier smoke-login request. Positive FR-14 admin CRUD requests are not included because the collection must not store admin credentials.

The updated collection was imported into Postman Desktop as `HW06 - API Testing Copy`, preserving the existing collection. The FR-05 and FR-14 folders and collection-level script are present in that copy. The local Newman run confirms the exported script works, but does not replace the pending genuine Desktop Console screenshot.

The GitHub Actions workflow reads `BASE_URL` and `STUDENT_ID` repository variables. A GitHub-hosted runner cannot reach a developer's `localhost`; configure a reachable test SUT before running CI.

Do not commit a real token or password. The `.gitignore` excludes private local environment files.
