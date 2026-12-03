# Postman Assets

`HW06_Collection.json` is the collection used for every current Newman run and for CI.

| Folder | Content |
|---|---|
| `00 - Smoke Tests` | Product and category listing, regular-user login (sets `token`), admin login (sets `adminToken`; also builds an already-expired JWT in `expiredToken`), cart read |
| `01 - FR05 Product Listing & Search (workbook cases)` | 40 requests, one per FR-05 workbook case |
| `02 - FR07 Shopping Cart (workbook cases)` | 45 requests, one per FR-07 workbook case; the folder pre-request registers a fresh user per case so every cart starts empty |
| `03 - FR14 Category Management (workbook cases)` | 40 requests, one per FR-14 workbook case; write cases create their own disposable categories |

Request names start with the workbook Test Case ID. Run the whole collection in order: folders `02` and `03` need the tokens set by folder `00`.

## Environment

Create a private environment from `environments/local.template.json` (the `.gitignore` excludes `HW06_Local.postman_environment.json` and `local.json`) and set:

| Variable | Value |
|---|---|
| `baseUrl` | SUT URL, e.g. `http://localhost:3000` |
| `studentId` | `23120184` (required; the collection script fails without it) |
| `adminEmail`, `adminPassword` | The SUT's seeded admin account (see `eshop-sut/backend/database.js`). Never commit them. |

The collection-level pre-request script sets and logs `X-Student-Id` on every request. Requests sent from scripts with `pm.sendRequest` add the same header. Verify it in the Postman Console before capturing `evidence/pre-request/X-Student-Id-Console.png`, and do not show passwords or JWTs in screenshots.

The collection variable `sutJwtDemoKey` holds the demo signing key published in `eshop-sut/backend/server.js`. It is used only to build an expired JWT for TC_FR07_AI_012/015.

## Running with Newman

```
newman run postman/HW06_Collection.json -e postman/environments/HW06_Local.postman_environment.json --reporters cli,htmlextra --reporter-htmlextra-skipSensitiveData
```

The cases write data (categories, carts, one test product), so run them against a disposable SUT instance. The EShop backend reseeds its database on every start.

The GitHub Actions workflow reads `BASE_URL` and `STUDENT_ID` (repository variables) and `ADMIN_EMAIL` and `ADMIN_PASSWORD` (repository secrets). A GitHub-hosted runner cannot reach a developer's `localhost`.
