# AI-08 - FR-07 Student-Added Test Cases

> **Status update (2026-12-04):** This is a design record written before execution. Its `NOT RUN` / pending statements are historical. All 125 workbook cases were later executed from `postman/HW06_Collection.json` (78 PASS, 47 FAIL, 0 BLOCKED, 0 NOT RUN). Current results are in `test-cases/HW06_Test_Cases.xlsx`, `reports/newman/HW06_Full_Collection_20261203.*` and `docs/report.md` §6; bugs are in `docs/BUG_REPORTS.md`.

## 1. Objective

This report extends the existing FR-07 cart suite with five original test cases that were not covered by the 35 AI-generated candidates or the five existing manual cases. The cases focus on multi-request state consistency, JWT-session state, client-controlled price integrity, ownership spoofing, and missing price data.

No student-designed case is marked as executed or passed. `Actual Result`, screenshots, and evidence remain pending until real Postman execution.

## 2. Existing AI Coverage Review

The workbook was inspected row by row in `FR07_Cart`. The 35 candidates were:

| Coverage group | AI IDs reviewed | Coverage observations |
|---|---|---|
| GET/POST and response shape | AI-001 to AI-004 | Characterizes JSON shapes; exact schemas/statuses remain incomplete |
| Positive add and read-after-write | AI-005 to AI-008 | Existing product, positive quantity, second product, and one GET-after-POST sequence |
| JWT authentication | AI-009 to AI-015 | Missing/malformed/invalid/expired token concepts |
| Cart isolation | AI-016 to AI-017 | Cross-user read/mutation concepts |
| Product ID partitions | AI-018 to AI-023 | Zero, negative, decimal, numeric string, null, and nonexistent IDs |
| Product name partitions | AI-024 to AI-027 | Empty, null, numeric, and markup-like names |
| Price partitions | AI-028 to AI-031 | Zero, negative, numeric string, and null prices |
| Quantity partitions | AI-032 to AI-035 | Decimal, numeric string, null, and large quantities |

The manual cases cover quantity zero, quantity negative, duplicate product, missing ID, and missing quantity. These were not counted as gaps because they already exist and the AI generation prompt explicitly excluded them.

## 3. Identified Coverage Gaps

1. The AI suite tests individual tampered price values, but does not compare a positive client-supplied cart price against the authoritative catalog price.
2. The AI suite tests cross-user read/mutation isolation (AI-016/017), but does not test a client-supplied ownership field being used to override or spoof the authenticated user identity.
3. The AI suite has a manual duplicate-product observation and one simple read-after-write case, but no repeated POST sequence where the same product ID is sent again with conflicting name/price metadata.
4. The AI suite checks separate user cart isolation, but not whether the same user's cart remains consistent across logout and a later login or re-issued JWT.
5. The AI suite covers null price, but not an omitted `price` field in an otherwise complete add request.

## 4. Five Student-Designed Test Cases

### STU_FR07_001 - Reject or normalize a positive price that differs from catalog

| Field | Description |
|---|---|
| Test Case ID | STU_FR07_001 |
| Title | Reject or normalize a positive price that differs from catalog |
| Feature | FR-07 Shopping Cart |
| Test Design Technique | Security, Data Integrity, Client-side price tampering |
| Gap Identified | AI tests zero, negative, string, and null prices, but not a positive price changed to a value inconsistent with product ID 1 |
| Preconditions | Backend running; valid user JWT; product ID 1 exists and catalog price is 30,000,000 |
| Test Data | Product ID 1; name `iPhone 15 Pro Max`; tampered price `1`; quantity `1` |
| HTTP Method | POST |
| Endpoint | `/api/cart` |
| Headers | `X-Student-Id: 23120184`, `Authorization: Bearer <valid User JWT>`, `Content-Type: application/json` |
| Request Body | `{"id":1,"name":"iPhone 15 Pro Max","price":1,"quantity":1}` |
| Execution Steps | 1. Record the cart state. 2. Record catalog product ID 1 and its price. 3. Send the POST request. 4. Call GET `/api/cart`. 5. Verify whether the cart price matches the catalog and whether the cart state changed unexpectedly. |
| Expected Result | **NEEDS CLARIFICATION.** FR-07/SFR-08 describe cart totals and checkout recalculation, but no cart POST rule explicitly requires the server to verify `price` against the catalog. A safe implementation should reject mismatch or replace client data with catalog data; exact status/body is not specified. |
| Actual Result | NOT EXECUTED |
| Execution Status | NOT RUN |
| Verdict | INCOMPLETE |
| Requirement Reference | SRS FR-07 (cart display and unit amount); SRS FR-08 (backend-controlled totals); API Specification Section 4.2; needs cart price-integrity clarification |
| Risk | Client may understate prices or persist inconsistent cart data |
| Evidence | `PENDING` |

### STU_FR07_002 - Client-supplied User ID / Ownership Spoofing

| Field | Description |
|---|---|
| Test Case ID | STU_FR07_002 |
| Title | Client-supplied User ID / Ownership Spoofing |
| Feature | FR-07 Shopping Cart |
| Test Design Technique | Security, Mass Assignment, Authorization Boundary |
| Gap Identified | AI-016/017 test user isolation without sending a separate ownership field in the POST body |
| Preconditions | Backend running; valid JWTs for two disposable accounts, User A and User B; record both carts |
| Test Data | User A JWT; body `{"id":1,"name":"iPhone 15 Pro Max","price":30000000,"quantity":1,"userId":"<User B ID>"}` |
| HTTP Method | POST |
| Endpoint | `/api/cart` |
| Headers | `X-Student-Id: 23120184`, `Authorization: Bearer <valid User JWT>`, `Content-Type: application/json` |
| Request Body | `{"id":1,"name":"iPhone 15 Pro Max","price":30000000,"quantity":1,"userId":"<User B ID>"}` |
| Execution Steps | 1. Login as User A and obtain its JWT. 2. Login as User B and obtain its JWT. 3. Record both carts. 4. Send POST `/api/cart` with User A's JWT and `userId` set to User B's ID. 5. Call GET `/api/cart` with User A's JWT. 6. Call GET `/api/cart` with User B's JWT. 7. Verify that only User A's identity from the JWT owns the added item and that neither cart was overwritten or cross-owned. |
| Expected Result | **NEEDS CLARIFICATION for exact status/body.** The ownership field is extra and no request-contract rule is documented; the implementation should determine ownership from the authenticated JWT rather than trusting `userId`. The test must verify that User B's cart is unchanged and the item remains in User A's cart if accepted. |
| Actual Result | NOT EXECUTED |
| Execution Status | NOT RUN |
| Verdict | VALID |
| Requirement Reference | SRS FR-07; SRS SEC-02 (valid JWT); API Specification Section 4.2; extra-field and ownership behavior are not specified |
| Risk | Mass-assignment or authorization-boundary defects could cause cross-user cart mutation or ownership spoofing |
| Evidence | `PENDING` |

### STU_FR07_003 - Repeated same-ID POST with conflicting metadata

| Field | Description |
|---|---|
| Test Case ID | STU_FR07_003 |
| Title | Repeated same-ID POST with conflicting metadata |
| Feature | FR-07 Shopping Cart |
| Test Design Technique | State Transition, Data Integrity, Product identity consistency |
| Gap Identified | The manual duplicate test uses the same name and price; AI-005 to AI-008 do not send conflicting metadata for the same ID across two POST operations |
| Preconditions | Backend running; valid user JWT; catalog ID 1 is iPhone 15 Pro Max at 30,000,000; record initial cart |
| Test Data | First POST: `{"id":1,"name":"iPhone 15 Pro Max","price":30000000,"quantity":1}`. Second POST: `{"id":1,"name":"CONFLICTING_NAME","price":1,"quantity":2}` |
| HTTP Method | POST then POST then GET |
| Endpoint | `/api/cart` |
| Headers | `X-Student-Id: 23120184`, `Authorization: Bearer <valid User JWT>`, `Content-Type: application/json` |
| Request Body | Two POST bodies as listed in Test Data |
| Execution Steps | 1. GET initial cart. 2. POST quantity 1 with catalog metadata. 3. POST quantity 2 with conflicting name and price for ID 1. 4. GET `/api/cart`. 5. Verify ID consistency, quantity, duplicate-line behavior, and whether a conflicting name/price was persisted. |
| Expected Result | FR-07 explicitly requires adding the same product to increase quantity instead of creating a separate row. Therefore, the observed cart must not contain inconsistent duplicate representations; metadata handling and exact HTTP/error status need clarification. |
| Actual Result | NOT EXECUTED |
| Execution Status | NOT RUN |
| Verdict | INCOMPLETE |
| Requirement Reference | SRS FR-07 (same product increases quantity); API Specification Sections 4.1-4.2 |
| Risk | Duplicate lines or conflicting identity metadata produce wrong totals and inconsistent cart display |
| Evidence | `PENDING` |

### STU_FR07_004 - Cart consistency after logout and re-login

| Field | Description |
|---|---|
| Test Case ID | STU_FR07_004 |
| Title | Cart consistency after logout and re-login |
| Feature | FR-07 Shopping Cart |
| Test Design Technique | State Transition, Authentication Session Persistence |
| Gap Identified | AI-016/017 test two-user isolation and AI-009 to AI-015 test tokens, but none use one account across logout/re-login and a re-issued JWT |
| Preconditions | Backend running without restart; valid test account `test@eshop.com`; obtain a new JWT after re-login |
| Test Data | Add ID 1, name `iPhone 15 Pro Max`, price `30000000`, quantity `2`; no new cart data during logout/re-login |
| HTTP Method | POST then GET |
| Endpoint | `/api/cart` |
| Headers | `X-Student-Id: 23120184`, `Authorization: Bearer <valid or re-issued JWT>`, `Content-Type: application/json` |
| Request Body | `{"id":1,"name":"iPhone 15 Pro Max","price":30000000,"quantity":2}` |
| Execution Steps | 1. Login and obtain JWT 1. 2. POST the item. 3. GET cart and record the state. 4. Simulate logout. 5. Login again and obtain JWT 2. 6. GET `/api/cart` using JWT 2. 7. Confirm whether cart state is unchanged and belongs to the same user. |
| Expected Result | **NEEDS CLARIFICATION.** The implementation stores carts in an in-memory map keyed by user ID, so the test may characterize persistence across token replacement only while the server process remains running. The SRS/API does not formally specify this persistence or behavior after server restart. |
| Actual Result | NOT EXECUTED |
| Execution Status | NOT RUN |
| Verdict | INCOMPLETE |
| Requirement Reference | SRS FR-07 (cart state) and FR-02 (successful login returns JWT); API Specification Sections 1.2 and 4.1 |
| Risk | Users may lose cart state unexpectedly or receive another user's cart after re-authentication |
| Evidence | `PENDING` |

### STU_FR07_005 - POST cart item with omitted price

| Field | Description |
|---|---|
| Test Case ID | STU_FR07_005 |
| Title | POST cart item with omitted price |
| Feature | FR-07 Shopping Cart |
| Test Design Technique | Negative Testing, Missing-field Data Integrity |
| Gap Identified | AI-031 covers price `null`, but no AI case omits the `price` property entirely |
| Preconditions | Backend running; valid user JWT; record initial cart |
| Test Data | ID `1`; name `iPhone 15 Pro Max`; quantity `1`; no `price` field |
| HTTP Method | POST |
| Endpoint | `/api/cart` |
| Headers | `X-Student-Id: 23120184`, `Authorization: Bearer <valid User JWT>`, `Content-Type: application/json` |
| Request Body | `{"id":1,"name":"iPhone 15 Pro Max","quantity":1}` |
| Execution Steps | 1. Record initial cart state. 2. Send the request without `price`. 3. Call GET `/api/cart`. 4. Verify whether an incomplete item is persisted and whether a price is inferred or validated. |
| Expected Result | **NEEDS CLARIFICATION.** The API example includes `price`, but API Specification Section 4.2 does not state that it is required or define omitted-field handling. The safest design oracle is reject the incomplete item, but exact status/body must not be invented. |
| Actual Result | NOT EXECUTED |
| Execution Status | NOT RUN |
| Verdict | INCOMPLETE |
| Requirement Reference | API Specification Section 4.2 request example; SRS FR-07 unit-price display; field requiredness is not specified |
| Risk | Incomplete cart rows may cause missing or incorrect unit-price/total calculations |
| Evidence | `PENDING` |

## 5. Why AI Missed Each Case

### STU_FR07_001

1. **AI coverage gap:** AI-028 through AI-031 cover price zero, negative, numeric string, and null. None sends a positive price that differs from the catalog. AI-005 uses the catalog price only.
2. **Likely reason:** The prompt emphasized partition values and field types, not a cross-source identity check between cart ID and catalog price.
3. **Human contribution:** The human review compared the illustrated POST price with the real seeded product catalog and identified client-authority as a data-integrity risk.
4. **Evidence:** AI-028 to AI-031; API Specification Section 4.2; implementation [server.js](/d:/eshop-sut/backend/server.js:290) stores the posted body without server-side catalog verification.

### STU_FR07_002

1. **AI coverage gap:** AI-016/017 test that User B cannot read or mutate User A's cart in isolation, but they do not place a client-supplied `userId` in the POST body.
2. **Likely reason:** The AI suite modeled cross-user isolation as separate authenticated requests, not as Mass Assignment or ownership spoofing through an extra request field.
3. **Human contribution:** The human review identified that ownership must come from the JWT subject, while the Cart POST implementation and API specification do not document handling of a client-supplied `userId`.
4. **Evidence:** AI-016 and AI-017; API Specification Section 4.2; implementation [server.js](/d:/eshop-sut/backend/server.js:290) derives `userId` from `req.user.id` and ignores body ownership fields.

### STU_FR07_003

1. **AI coverage gap:** AI-005 to AI-008 cover positive add and read-after-write, while the manual suite covers only a duplicate request with consistent metadata.
2. **Likely reason:** The AI suite was mostly single-request partition testing and lacked a conflicting multi-request state sequence.
3. **Human contribution:** The human review combined SRS FR-07 duplicate behavior with product identity consistency and found the metadata-conflict variant.
4. **Evidence:** AI-006, AI-007, AI-008; manual duplicate test `TC_FR07_DUPLICATE_001`; SRS FR-07; implementation [server.js](/d:/eshop-sut/backend/server.js:290) appends each POST body.

### STU_FR07_004

1. **AI coverage gap:** AI-009 to AI-015 cover token validation, while AI-016/017 cover user isolation. No case replaces a valid token through logout/re-login and verifies the same cart.
2. **Likely reason:** The prompt did not request authentication-session state, and implementation-specific cart storage is in memory rather than the database.
3. **Human contribution:** Repeated authentication is a separate state-transition concern: the cart should remain tied to user identity, not to a single JWT string.
4. **Evidence:** AI-009 to AI-017; SRS FR-02 and FR-07; implementation [server.js](/d:/eshop-sut/backend/server.js:14) uses `userCarts` keyed by `userId`.

### STU_FR07_005

1. **AI coverage gap:** AI-031 sends explicit `price: null`; no AI or manual test omits `price` from the JSON object.
2. **Likely reason:** The AI partition matrix represented price nullability but did not add a true missing-property variant.
3. **Human contribution:** Missing properties and explicit null properties are different JSON shapes and should be tested separately for data integrity.
4. **Evidence:** AI-031; API Specification Section 4.2; SRS FR-07.

## 6. Requirement Traceability

| Student case | Exact/related source | Classification |
|---|---|---|
| STU_FR07_001 | SRS FR-07, FR-08; API 4.2 | NEEDS CLARIFICATION for cart-price oracle |
| STU_FR07_002 | SRS FR-07, SEC-02; API 4.2 | NEEDS CLARIFICATION for extra-field behavior |
| STU_FR07_003 | SRS FR-07; API 4.1-4.2 | Implementation/state gap, explicit duplicate merge rule |
| STU_FR07_004 | SRS FR-02 and FR-07 | Implementation-based / NEEDS CLARIFICATION |
| STU_FR07_005 | API 4.2 and SRS FR-07 | NEEDS CLARIFICATION for requiredness |

## 7. Human Review Notes

- The five new cases add no execution data and make no PASS/FAIL claims.
- `NEEDS CLARIFICATION` is used where the API/SRS does not define requiredness, status, or response behavior.
- Implementation facts are distinguished from requirements.
- The ownership-spoofing case is a non-destructive authorization-boundary check.
- The re-login case must not restart the backend; persistence across process restarts is a separate, unspecified behavior.

## 8. Execution Plan

1. Start the local EShop backend and obtain one valid test-user JWT.
2. Record and isolate the test user's initial cart state before each case.
3. Use STU_FR07_001 and STU_FR07_005 with disposable cart data.
4. Run STU_FR07_002 with two disposable accounts and compare both carts afterward.
5. Run STU_FR07_003 as a two-POST sequence followed by GET.
6. Run STU_FR07_004 across two login sessions without restarting the server.
7. Attach genuine screenshots and replace `PENDING` evidence only after execution.

## 9. Conclusion

Exactly five student-added FR-07 cases were designed: two primarily security-focused, two primarily state-transition/state-consistency-focused, and one missing-field data-integrity case. The existing manual and AI suites remain unchanged.
