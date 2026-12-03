# AI-04 — FR-07 Security Testing Analysis

- **Assignment:** HW06 — API Testing
- **Feature:** FR-07 — Shopping Cart
- **AI tool:** ChatGPT
- **Analysis date:** 2026-12-03
- **Primary API source:** `eshop-sut/api_specification.md`, Section 4 — Cart & Orders
- **System requirements source:** `eshop-sut/README.md`, FR-07, FR-12, FR-19 and Section 9 — Security Requirements

> Scope: security test design for `GET /api/cart` and `POST /api/cart`. This document separates explicit requirements, related requirements, exploratory checks, and requirements that do not apply directly to FR-07. It is a test-design artifact; the test cases in this document have not all been executed.

## 1. Objective and scope

Identify security risks relevant to the Shopping Cart endpoints, map them to the EShop security requirements SEC-01–SEC-07, and define safe, repeatable test scenarios.

### In-scope endpoints

| Method | Endpoint | Security context |
|---|---|---|
| GET | `/api/cart` | API specification requires `Authorization: Bearer <token>` |
| POST | `/api/cart` | API specification requires `Authorization: Bearer <token>` |

Every HW06 request must also include `X-Student-Id: 23120184`. This is an assignment execution requirement, not one of the EShop SEC-01–SEC-07 requirements.

## 2. Security requirement traceability

The EShop SRS lists seven security requirements. Not all seven are directly testable through the two FR-07 endpoints. Do not force unrelated requirements onto the Cart API.

| Security ID | Requirement summary | FR-07 applicability | FR-07 test approach / disposition |
|---|---|---|---|
| SEC-01 | Passwords must not be stored in plaintext. | Not directly applicable to Cart endpoints. | Requires authentication/database storage inspection. Do not claim that a Cart API test proves password storage security. |
| SEC-02 | Sensitive APIs must require a valid JWT. | Directly applicable. | Test missing, malformed, invalid, expired and valid tokens on GET and POST Cart. Invalid/missing tokens must not grant access. Exact error status/body is not specified in the Cart API section. |
| SEC-03 | Admin APIs must check `role = 'admin'` in the JWT. | Not directly applicable to Cart endpoints, which are not documented as Admin APIs. | Cover on an Admin API such as Category Management (FR-14), not by assuming that an Admin token must be rejected by Cart. |
| SEC-04 | User-entered data displayed in the UI must be escaped; do not use `innerHTML` directly. | Applicable to Cart data rendered by the UI. | Submit an inert markup-like product name, retrieve/display it in the cart UI, and verify it is shown as text rather than interpreted markup. API response inspection alone cannot prove UI escaping. |
| SEC-05 | Database queries must use parameterized queries rather than string concatenation. | Relevant to Cart database operations. | Use non-destructive special-character input in a text field and inspect for SQL errors, unauthorized data exposure or unintended data changes. A black-box API test cannot conclusively prove parameterization; source-code review is needed for confirmation. |
| SEC-06 | Profile update API must not allow the client to change `role`. | Not applicable to Cart endpoints. | Cover on `PUT /api/users/me`, not on FR-07. |
| SEC-07 | Password-reset OTP must have sufficient entropy (at least 6 digits), expire, and become invalid after use. | Not applicable to Cart endpoints. | Cover on Forgot Password / Reset Password APIs, not on FR-07. |

### Related functional requirements

- **FR-07:** Adding the same product to the cart must increase its quantity rather than create another line. This is an explicit functional requirement and is also relevant to cart integrity.
- **FR-12:** Admin APIs and specified data-changing Admin operations require a valid JWT and `role = 'admin'`. This is relevant to the separate FR-14 Category Management selection, not the Cart endpoints.
- **FR-19:** The Admin user list must not expose passwords. This is not a Cart response rule, but it reinforces that password information must not be exposed in unrelated API responses.

## 3. Security test scenarios

### SEC-02 — JWT authentication

| Test ID | Scenario | Request setup | Expected security result | Requirement basis |
|---|---|---|---|---|
| SEC-FR07-001 | GET Cart without Authorization header | `GET /api/cart`; omit Authorization; keep `X-Student-Id` | Access denied; no cart data disclosed. Exact status/body: NOT SPECIFIED in Cart API section. | SEC-02 + API spec Cart header requirement |
| SEC-FR07-002 | POST Cart without Authorization header | `POST /api/cart`; omit Authorization; use a normal valid sample body | Request denied; cart must not be modified. Exact status/body: NOT SPECIFIED. | SEC-02 + API spec Cart header requirement |
| SEC-FR07-003 | GET Cart with malformed Bearer header | Use malformed scheme or empty token | Access denied; no cart data disclosed. Exact status/body: NOT SPECIFIED. | SEC-02 |
| SEC-FR07-004 | GET Cart with invalid/tampered token | Use a deliberately invalid test token; do not use another user's real token | Access denied; no cart data disclosed. Exact status/body: NOT SPECIFIED. | SEC-02 |
| SEC-FR07-005 | POST Cart with expired token | Use a test token configured to be expired in a controlled test environment | Request denied; cart must not be modified. Exact status/body: NOT SPECIFIED. | SEC-02 |
| SEC-FR07-006 | GET/POST Cart with valid JWT | Use a valid normal-user JWT | Request is authenticated and proceeds according to the endpoint's functional behavior. | Positive control for SEC-02 |

### Cart ownership / IDOR-style exploratory checks

The API spec requires JWT for Cart APIs, but the FR-07 section does not explicitly describe cross-user cart isolation. Treat this as a recommended security/authorization check and a specification clarification item, not as a fully explicit FR-07 oracle.

| Test ID | Scenario | Request setup | Expected security objective | Classification |
|---|---|---|---|---|
| SEC-FR07-007 | User B must not see User A's cart | Create distinct test data under User A; call GET Cart with User B's JWT | User B should receive only their own cart data; User A's data should not be disclosed. Confirm ownership rule with instructor/spec owner if strict traceability is required. | Exploratory / NEEDS CLARIFICATION |
| SEC-FR07-008 | User B cannot change User A's cart | Add item as User A; send POST as User B; verify each user's cart independently | A request authenticated as User B must not mutate User A's cart. Confirm ownership rule with instructor/spec owner. | Exploratory / NEEDS CLARIFICATION |

### SEC-04 — Safe rendering of user-controlled cart data

| Test ID | Scenario | Request setup | Expected security objective | Classification |
|---|---|---|---|---|
| SEC-FR07-009 | Markup-like product name is displayed as text | In a controlled local test, submit a harmless name such as `<b>FR07_MARKER</b>` and view the cart page | The UI displays the literal text; it must not interpret the supplied string as markup. Do not use executable script payloads. | SEC-04; UI verification required |

**Evidence note:** Save both the POST/GET API response and a screenshot of the cart UI showing the inert marker as text. A Postman response alone is insufficient evidence for SEC-04.

### SEC-05 — Parameterized query protection

| Test ID | Scenario | Request setup | Expected security objective | Classification |
|---|---|---|---|---|
| SEC-FR07-010 | Quote/special-character text is treated as data | Submit a harmless product-name marker containing a quote and delimiter characters, e.g. `FR07_O'Brien_;_MARKER` | Input is handled as data; no SQL error, unrelated rows exposed, or unintended data mutation occurs. | SEC-05; black-box check |
| SEC-FR07-011 | Unexpected text type for numeric identifier is handled safely | In a controlled test, send a string marker instead of numeric `id` | Request is safely rejected or handled without SQL errors or unintended data access. Exact status/body is NOT SPECIFIED. | SEC-05 + exploratory input validation |

**Evidence note:** A passing black-box response does not prove parameterized queries are used. Inspect the relevant backend database calls for parameter binding before marking SEC-05 as fully verified.

### Response confidentiality / integrity checks

| Test ID | Scenario | Request setup | Expected security objective | Classification |
|---|---|---|---|---|
| SEC-FR07-012 | Cart response does not expose credentials | Call GET Cart with a valid test-user token | Cart response contains only cart-related data and does not expose password, password hash, JWT secret or another user's private data. | Security best-practice / verify against response contract |
| SEC-FR07-013 | Rejected unauthenticated POST has no side effect | Send POST Cart without JWT, then GET Cart with the valid owner token | Cart state remains unchanged by the rejected request. | SEC-02; can reuse manual evidence if the same setup is retained |

## 4. Mapping to the five manual observations already collected

These are actual observations from the user's Postman work, not newly executed AI test cases.

| Manual observation | Security relationship | How to use it |
|---|---|---|
| POST Cart without JWT returned `401 Unauthorized`; subsequent GET Cart was unchanged. | Direct evidence for SEC-02 and no-side-effect behavior. | Record as executed PASS, with screenshots. |
| Quantity = 0 accepted and persisted. | Primarily input validation / cart integrity, not a direct SEC-01–SEC-07 test. | Keep under functional/robustness testing; do not label it SEC-02/SEC-05 without further evidence. |
| Quantity = -1 accepted and persisted. | Primarily input validation / cart integrity. | Keep under functional/robustness testing. |
| Duplicate product created separate rows. | Violates the explicit FR-07 duplicate-item functional rule; also a cart integrity concern. | Keep under FR-07 functional/business-rule testing. |
| Missing Product ID accepted and persisted. | Request validation / data integrity; potentially relevant to SEC-05 only after checking DB query handling. | Keep as robustness observation; do not infer SQL injection from this result. |

## 5. Recommended test execution order

1. Run SEC-FR07-001 and SEC-FR07-002 (missing token) using the local test environment.
2. Run SEC-FR07-003 and SEC-FR07-004 (malformed/invalid token).
3. Run SEC-FR07-005 only if an expired test token can be prepared safely in the local environment.
4. Run SEC-FR07-006 as the valid-token control.
5. Run SEC-FR07-007 and SEC-FR07-008 with two separate test accounts; do not use another person's account.
6. Run SEC-FR07-009 using the inert markup marker and verify in the UI.
7. Run SEC-FR07-010 and SEC-FR07-011 with non-destructive marker values only.
8. Inspect response fields for SEC-FR07-012.
9. Reuse the existing no-JWT side-effect verification for SEC-FR07-013 where the evidence is sufficient.

Do not run these tests against production data. Keep them within the provided local EShop test environment and use disposable test accounts/data.

## 6. Coverage summary

| Requirement | Direct FR-07 coverage | Notes |
|---|---|---|
| SEC-01 | No | Requires password-storage/authentication data verification. |
| SEC-02 | Yes | Core JWT requirement for GET/POST Cart. |
| SEC-03 | No | Applies to Admin APIs; cover with FR-14. |
| SEC-04 | Partial | Requires UI rendering verification in addition to API calls. |
| SEC-05 | Partial | API probes plus source-code inspection required. |
| SEC-06 | No | Applies to profile update API; not Cart. |
| SEC-07 | No | Applies to password reset OTP APIs; not Cart. |

A non-applicable mapping is not a claim that the overall homework requirement has been ignored. The relevant SEC items should be covered by the selected APIs where they actually apply, and the report should explain the scope boundary.

## 7. Specification gaps / clarification questions

1. Does FR-07 guarantee that each user's cart is isolated by the identity in the JWT?
2. What exact HTTP status and response body must be returned for missing, malformed, invalid and expired JWTs?
3. Is there a defined schema for Cart GET/POST responses, including allowed fields?
4. Which user-controlled cart fields are persisted, and what is the expected handling of markup-like strings when displayed?
5. Which backend query functions implement cart reads/writes, so SEC-05 can be confirmed by source inspection?

## 8. AI prompt record

The analysis task for this phase was:

> Analyze Security Testing for EShop FR-07 Shopping Cart using the API Specification and SRS. Map SEC-01–SEC-07 to the selected Cart endpoints. Identify directly applicable, partially applicable, and not-applicable requirements. Design safe security test scenarios for JWT authentication, cart ownership/IDOR, safe rendering, parameterized queries, response confidentiality, and no-side-effect behavior. Distinguish explicit requirements from exploratory checks, do not invent exact status codes or response schemas, and provide traceability tables plus a recommended execution order.

## 9. Human review checklist

- [ ] Confirm API spec still requires Bearer JWT for both Cart endpoints.
- [ ] Confirm SEC-01–SEC-07 mappings against the current SRS README.
- [ ] Keep SEC-03/SEC-06/SEC-07 out of FR-07 expected results because they concern other endpoint families.
- [ ] Do not mark SEC-04 passed from Postman output alone; inspect the cart UI.
- [ ] Do not mark SEC-05 fully passed from a black-box test alone; inspect backend parameter binding.
- [ ] Mark user cart isolation as NEEDS CLARIFICATION unless an authoritative requirement is found.
- [ ] Record actual results only after executing the cases; this file contains test designs, not fabricated execution results.
