# HW06 — Bug Reports (FR-05, FR-07, FR-14)

**Student ID:** 23120184
**SUT:** EShop backend (https://github.com/ttbhanh/eshop-sut), run as an isolated local copy with a fresh seeded database at `http://localhost:3301`.
**Execution evidence:** `reports/newman/HW06_Full_Collection_20261203.html` (each request is named after its workbook Test Case ID), sanitized `HW06_Full_Collection_20261203.json`, CLI log `HW06_Full_Collection_20261203.log`.
**Collection:** `postman/HW06_Collection.json` (folders `01`–`03`).

Every bug below was reproduced by the Newman run and checked against the SUT source (`backend/server.js`). Each bug is filed on the Issues page of the SUT fork https://github.com/nguyenanhtuan2702/eshop-sut/issues (label `bug`, title prefix `[HW06]`). Screenshots of the issue pages are in `evidence/bugs/` (`BUG-xx_Issue_nnn.png`, plus `HW06_Issues_List.png`).

## Summary

| Bug | Title | Feature | Severity | Requirement | Linked test cases | GitHub Issue |
|---|---|---|---|---|---|---|
| BUG-01 | SQL injection in product search (`search` concatenated into SQL) | FR-05 | High | SEC-05 | STU_FR05_003, TC_FR05_AI_017, TC_FR05_AI_018 | [#204](https://github.com/nguyenanhtuan2702/eshop-sut/issues/204) |
| BUG-02 | `POST /api/products` creates a product without any JWT | FR-05 / FR-15 | High | API spec §3.3 (admin only), SEC-02, SEC-03 | TC_FR05_AI_032 | [#205](https://github.com/nguyenanhtuan2702/eshop-sut/issues/205) |
| BUG-03 | Adding the same product twice creates a second cart row | FR-07 | Medium | SRS FR-07 | TC_FR07_DUPLICATE_001, STU_FR07_003 | [#206](https://github.com/nguyenanhtuan2702/eshop-sut/issues/206) |
| BUG-04 | Cart stores client-supplied price (0, negative, 1, null, string, missing) | FR-07 | High | SRS FR-07, FR-08 (backend computes money values), FR-15 (price > 0) | TC_FR07_AI_028–031, STU_FR07_001, STU_FR07_003, STU_FR07_005 | [#207](https://github.com/nguyenanhtuan2702/eshop-sut/issues/207) |
| BUG-05 | Cart stores invalid or non-catalog product IDs and names | FR-07 | Medium | SRS FR-07; API spec §4.2 body shape | TC_FR07_MISSING_ID_001, TC_FR07_AI_018–026 | [#208](https://github.com/nguyenanhtuan2702/eshop-sut/issues/208) |
| BUG-06 | Cart stores invalid quantities (0, −1, 1.5, "2", null, missing) | FR-07 | Medium | SRS FR-06 (positive integer ≥ 1), FR-07 | TC_FR07_QTY_ZERO_001, TC_FR07_QTY_NEG_001, TC_FR07_MISSING_QTY_001, TC_FR07_AI_032–034 | [#209](https://github.com/nguyenanhtuan2702/eshop-sut/issues/209) |
| BUG-07 | `Authorization: Token <jwt>` is accepted (Bearer scheme not enforced) | FR-07 | Low | API spec §4 (`Authorization: Bearer <token>`), SEC-02 | TC_FR07_AI_010, TC_FR07_AI_013 | [#210](https://github.com/nguyenanhtuan2702/eshop-sut/issues/210) |
| BUG-08 | Regular user can create, update and delete categories | FR-14 | High | SRS FR-12, SEC-03 | TC_FR14_AI_007, TC_FR14_AI_019, TC_FR14_AI_027, STU_FR14_001, STU_FR14_002 | [#211](https://github.com/nguyenanhtuan2702/eshop-sut/issues/211) |
| BUG-09 | Missing, empty, null or whitespace category name is accepted | FR-14 | Medium | SRS FR-14 (name required, not blank) | TC_FR14_AI_008–011, TC_FR14_AI_021, TC_FR14_AI_022 | [#212](https://github.com/nguyenanhtuan2702/eshop-sut/issues/212) |
| BUG-10 | PUT/DELETE on a nonexistent category reports success | FR-14 | Low | HTTP semantics (RFC 9110 404) | TC_FR14_AI_023, TC_FR14_AI_024, TC_FR14_AI_030, TC_FR14_AI_031 | [#213](https://github.com/nguyenanhtuan2702/eshop-sut/issues/213) |
| BUG-11 | Deleting a category leaves products pointing at the deleted category | FR-14 | Medium | SRS FR-15 (category must come from the existing list) | TC_FR14_AI_032 | [#214](https://github.com/nguyenanhtuan2702/eshop-sut/issues/214) |
| BUG-12 | Malformed JSON returns an HTML page with a server stack trace | FR-14 | Low | Information disclosure (security hygiene) | TC_FR14_AI_033 | [#215](https://github.com/nguyenanhtuan2702/eshop-sut/issues/215) |

Bugs per API: FR-05 = 2, FR-07 = 5, FR-14 = 5; total 12.

Bugs the AI-generated suites missed: BUG-01 (no AI case sent an SQL metacharacter; the student case STU_FR05_003 found it), BUG-02 (the AI case only "recorded" the POST response instead of asserting admin protection), BUG-04 (the AI cases left the price oracle unspecified; STU_FR07_001 made the catalog-price rule explicit), and BUG-07 (the AI case was previously marked PASS without checking that the `Token` scheme was actually accepted).

---

## BUG-01 — SQL injection in product search

- **API:** `GET /api/products?search=` (FR-05) · **Severity:** High · **Priority:** High
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/204 (screenshot `evidence/bugs/BUG-01_Issue_204.png`)
- **Requirement:** SEC-05 — database queries must use parameterized queries, not string concatenation.
- **Root cause (source):** `server.js` builds ``SELECT * FROM products WHERE name LIKE '%${searchQuery}%'``.
- **Steps:** 1) `GET /api/products?search=%27` 2) `GET /api/products?search=zzz'%20OR%20name%20LIKE%20'`
- **Expected:** both keywords are treated as literal text: HTTP 200 and an empty array (no product name contains them).
- **Actual:** step 1 returns **HTTP 500** with body `<h1>Database Error</h1><p>SQLITE_ERROR: unrecognized token: "'"</p>` (the database error is also disclosed). Step 2 returns **every product**, proving the payload changes the WHERE clause. Related: `%` and `_` are not escaped, so `search=%` and `search=_` also return every product (TC_FR05_AI_017/018).
- **Evidence:** HTML report requests `STU_FR05_003`, `TC_FR05_AI_017`, `TC_FR05_AI_018`; Postman screenshots `evidence/FR-05/STU_FR05_003_Response.png`, `STU_FR05_003_Tests.png`.

## BUG-02 — Product creation without authentication

- **API:** `POST /api/products` · **Severity:** High · **Priority:** High
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/205 (screenshot `evidence/bugs/BUG-02_Issue_205.png`)
- **Requirement:** API spec §3.3 lists product create/update/delete as *admin* operations; SEC-02 requires a valid JWT; SEC-03 requires `role = 'admin'`.
- **Root cause (source):** the route has no `authenticateToken` middleware and no role check.
- **Steps:** `POST /api/products` with body `{}` and **no** `Authorization` header.
- **Expected:** 401/403; no product is created.
- **Actual:** HTTP 200 `{"message":"Product created","id":6}`; a product row with null name and price is inserted (the test then removes it).
- **Evidence:** HTML report request `TC_FR05_AI_032`; Postman screenshots `evidence/FR-05/TC_FR05_AI_032_Response.png`, `TC_FR05_AI_032_Tests.png`.

## BUG-03 — Duplicate product is not merged in the cart

- **API:** `POST /api/cart`, `GET /api/cart` · **Severity:** Medium · **Priority:** High
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/206 (screenshot `evidence/bugs/BUG-03_Issue_206.png`)
- **Requirement:** SRS FR-07 — adding the same product again increases its quantity and does not create a new row.
- **Steps:** as a fresh user, POST product 2 with quantity 1, then POST product 2 with quantity 2, then GET the cart.
- **Expected:** one row for product 2 with quantity 3.
- **Actual:** two rows (quantities 1 and 2). STU_FR07_003 shows the same when the second POST also carries a conflicting name/price: both conflicting rows are kept.
- **Evidence:** HTML report requests `TC_FR07_DUPLICATE_001`, `STU_FR07_003`; screenshots in `evidence/FR-07/`.

## BUG-04 — Client controls the price stored in the cart

- **API:** `POST /api/cart` · **Severity:** High · **Priority:** High
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/207 (screenshot `evidence/bugs/BUG-04_Issue_207.png`)
- **Requirement:** SRS FR-08 — the backend computes money values and does not accept client totals; FR-15 — price must be > 0. The cart therefore must use the catalog price (or reject a mismatch).
- **Root cause (source):** the handler pushes `req.body` into the cart unchanged.
- **Steps:** as a fresh user, POST `{"id":1,"name":"iPhone 15 Pro Max","price":1,"quantity":1}` (also price 0, −1, null, `"30000000"`, or no price), then GET the cart.
- **Expected:** request rejected, or the stored row carries the catalog price 30000000 as a number.
- **Actual:** the row is stored with price 1 (respectively 0, −1, null, the string, or no price).
- **Evidence:** HTML report requests `STU_FR07_001`, `TC_FR07_AI_028`–`031`, `STU_FR07_005`.

## BUG-05 — Cart accepts invalid product references

- **API:** `POST /api/cart` · **Severity:** Medium · **Priority:** Medium
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/208 (screenshot `evidence/bugs/BUG-05_Issue_208.png`)
- **Requirement:** SRS FR-07 (the cart lists catalog products); API spec §4.2 body `{id, name, price, quantity}`.
- **Steps:** as a fresh user, POST an item with product id 0, −1, 1.5, `"1"`, null, 999999, or no id; or with name `""`, null, or `12345`; then GET the cart.
- **Expected:** rejected, or not stored; a stored row must reference an existing product and use its catalog name.
- **Actual:** every variant is stored as sent (HTTP 200 "Added to cart").
- **Evidence:** HTML report requests `TC_FR07_MISSING_ID_001`, `TC_FR07_AI_018`–`026`.

## BUG-06 — Cart accepts invalid quantities

- **API:** `POST /api/cart` · **Severity:** Medium · **Priority:** Medium
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/209 (screenshot `evidence/bugs/BUG-06_Issue_209.png`)
- **Requirement:** SRS FR-06 — quantity is a positive integer, minimum 1; FR-07 cart quantity.
- **Steps:** as a fresh user, POST product 1 with quantity 0, −1, 1.5, `"2"`, null, or no quantity; then GET the cart.
- **Expected:** rejected (4xx) and not stored.
- **Actual:** HTTP 200 and the row is stored with the invalid quantity.
- **Evidence:** HTML report requests `TC_FR07_QTY_ZERO_001`, `TC_FR07_QTY_NEG_001`, `TC_FR07_MISSING_QTY_001`, `TC_FR07_AI_032`–`034`; screenshots `evidence/FR-07/TC_FR07_Quantity_Zero.png`, `TC_FR07_Negative_Quantity.png`, `TC_FR07_POST_Add_to_Cart_Missing_Quantity.png`.

## BUG-07 — Authorization scheme is not checked

- **API:** `GET /api/cart`, `POST /api/cart` · **Severity:** Low · **Priority:** Low
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/210 (screenshot `evidence/bugs/BUG-07_Issue_210.png`)
- **Requirement:** API spec §4 requires `Authorization: Bearer <token>`; SEC-02.
- **Root cause (source):** `authenticateToken` takes the second word of the header without checking that the first is `Bearer`.
- **Steps:** send a valid JWT as `Authorization: Token <jwt>`.
- **Expected:** 401/403.
- **Actual:** HTTP 200; GET returns the cart and POST modifies it.
- **Evidence:** HTML report requests `TC_FR07_AI_010`, `TC_FR07_AI_013`.

## BUG-08 — Missing admin-role check on category writes

- **API:** `POST/PUT/DELETE /api/categories` · **Severity:** High · **Priority:** High
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/211 (screenshot `evidence/bugs/BUG-08_Issue_211.png`)
- **Requirement:** SRS FR-12 and SEC-03 — admin APIs must check `role = 'admin'` in the token.
- **Root cause (source):** the routes only use `authenticateToken`; no role check.
- **Steps:** log in as the seeded regular user; POST a category, PUT a disposable category, DELETE a disposable category. Also POST with body `"role":"admin"` or `"userId":1`.
- **Expected:** 403 and no data change.
- **Actual:** HTTP 200 for all; the category is created, renamed, or deleted.
- **Evidence:** HTML report requests `TC_FR14_AI_007`, `TC_FR14_AI_019`, `TC_FR14_AI_027`, `STU_FR14_001`, `STU_FR14_002`; Postman screenshots `evidence/FR-14/TC_FR14_AI_007_Response.png`, `TC_FR14_AI_007_Tests.png`.

## BUG-09 — Blank category name accepted

- **API:** `POST /api/categories`, `PUT /api/categories/:id` · **Severity:** Medium · **Priority:** Medium
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/212 (screenshot `evidence/bugs/BUG-09_Issue_212.png`)
- **Requirement:** SRS FR-14 — category name is required and must not be empty.
- **Steps:** as admin, POST `{}` / `{"name":""}` / `{"name":null}` / `{"name":"   "}`; PUT `{}` or `{"name":""}` on a disposable category.
- **Expected:** 4xx; the stored name is unchanged.
- **Actual:** HTTP 200; categories with null/empty/blank names are stored, and PUT blanks an existing name.
- **Evidence:** HTML report requests `TC_FR14_AI_008`–`011`, `TC_FR14_AI_021`, `TC_FR14_AI_022`; Postman screenshots `evidence/FR-14/TC_FR14_AI_008_Response.png`, `TC_FR14_AI_008_Tests.png`.

## BUG-10 — Success reported for nonexistent categories

- **API:** `PUT/DELETE /api/categories/:id` · **Severity:** Low · **Priority:** Low
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/213 (screenshot `evidence/bugs/BUG-10_Issue_213.png`)
- **Requirement:** RFC 9110 — a request for a resource that does not exist should receive 404; a success message must not be returned when nothing changed.
- **Steps:** as admin, PUT `/api/categories/999999`, PUT `/api/categories/0`, DELETE `/api/categories/999999`, DELETE the same disposable ID twice.
- **Expected:** 404.
- **Actual:** HTTP 200 `"Category updated"` / `"Category deleted"`.
- **Evidence:** HTML report requests `TC_FR14_AI_023`, `TC_FR14_AI_024`, `TC_FR14_AI_030`, `TC_FR14_AI_031`; Postman screenshots `evidence/FR-14/TC_FR14_AI_030_Response.png`, `TC_FR14_AI_030_Tests.png`.

## BUG-11 — Category delete breaks product references

- **API:** `DELETE /api/categories/:id` · **Severity:** Medium · **Priority:** Medium
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/214 (screenshot `evidence/bugs/BUG-11_Issue_214.png`)
- **Requirement:** SRS FR-15 — a product's category must be chosen from the existing list; deleting a category in use must be blocked or must re-assign its products.
- **Steps:** as admin, create a category, create a product in it, delete the category, list products.
- **Expected:** delete rejected, or the product no longer references the deleted ID.
- **Actual:** HTTP 200 and the product still has the deleted `category_id`.
- **Evidence:** HTML report request `TC_FR14_AI_032`; Postman screenshots `evidence/FR-14/TC_FR14_AI_032_Response.png`, `TC_FR14_AI_032_Tests.png`.

## BUG-12 — Stack trace returned for malformed JSON

- **API:** `POST /api/categories` · **Severity:** Low · **Priority:** Low
- **GitHub Issue:** https://github.com/nguyenanhtuan2702/eshop-sut/issues/215 (screenshot `evidence/bugs/BUG-12_Issue_215.png`)
- **Requirement:** security hygiene — error responses must not disclose server internals.
- **Steps:** as admin, POST the truncated body `{"name": "HW06_BROKEN"`.
- **Expected:** 400 with a short error message.
- **Actual:** HTTP 400 with an HTML page containing `SyntaxError ... at JSON.parse` and `node_modules` file paths.
- **Evidence:** HTML report request `TC_FR14_AI_033`; Postman screenshots `evidence/FR-14/TC_FR14_AI_033_Response.png`, `TC_FR14_AI_033_Tests.png`.

## GitHub Issues screenshots

Screenshots of the GitHub Issues page (`evidence/bugs/`), taken after the issues were created.

![GitHub Issues list](../evidence/bugs/HW06_Issues_List.png)

**BUG-01 — issue #204**

![BUG-01 issue #204](../evidence/bugs/BUG-01_Issue_204.png)

**BUG-02 — issue #205**

![BUG-02 issue #205](../evidence/bugs/BUG-02_Issue_205.png)

**BUG-03 — issue #206**

![BUG-03 issue #206](../evidence/bugs/BUG-03_Issue_206.png)

**BUG-04 — issue #207**

![BUG-04 issue #207](../evidence/bugs/BUG-04_Issue_207.png)

**BUG-05 — issue #208**

![BUG-05 issue #208](../evidence/bugs/BUG-05_Issue_208.png)

**BUG-06 — issue #209**

![BUG-06 issue #209](../evidence/bugs/BUG-06_Issue_209.png)

**BUG-07 — issue #210**

![BUG-07 issue #210](../evidence/bugs/BUG-07_Issue_210.png)

**BUG-08 — issue #211**

![BUG-08 issue #211](../evidence/bugs/BUG-08_Issue_211.png)

**BUG-09 — issue #212**

![BUG-09 issue #212](../evidence/bugs/BUG-09_Issue_212.png)

**BUG-10 — issue #213**

![BUG-10 issue #213](../evidence/bugs/BUG-10_Issue_213.png)

**BUG-11 — issue #214**

![BUG-11 issue #214](../evidence/bugs/BUG-11_Issue_214.png)

**BUG-12 — issue #215**

![BUG-12 issue #215](../evidence/bugs/BUG-12_Issue_215.png)
