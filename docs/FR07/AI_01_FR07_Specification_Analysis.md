# AI-01 — FR-07 API Specification Analysis

- **Assignment:** HW06 — API Testing
- **Feature:** FR-07 — Shopping Cart
- **AI tool:** ChatGPT
- **Analysis date:** 2026-12-03
- **Source:** `eshop-sut/api_specification.md`, Section 4 — Cart & Orders
- **Source URL:** https://github.com/ttbhanh/eshop-sut/blob/main/api_specification.md

> This is a source-based analysis. It distinguishes explicit requirements from assumptions and unspecified behavior. The JSON example is not treated as a complete validation contract.

## 1. Prompt template for a reproducible AI-01 run

> This is a reusable prompt template, not a verbatim transcript of the chat interaction.

Use this prompt with the API specification available in the conversation or attached as context:

```text
Act as an API test analyst. Analyze only the FR-07 Shopping Cart portion of the supplied EShop API specification.

Do not generate test cases yet.

Extract:
1. The endpoints, HTTP methods, and stated purposes.
2. Authentication requirements and required headers explicitly stated in the source.
3. The POST request body fields and the data types illustrated by the example.
4. Response status codes and response schemas, but only where the source explicitly specifies them.
5. Business rules explicitly stated for cart operations.
6. Specification gaps relevant to test design.

For every item, label it as one of:
- EXPLICIT: directly stated in the specification.
- ILLUSTRATED: shown only by an example; not necessarily a formal constraint.
- NOT SPECIFIED: the source does not define it.

Do not invent validation rules, status codes, response fields, duplicate-item behavior, or security requirements. Do not infer that an example establishes requiredness or boundary constraints.

Return a concise Markdown analysis with Endpoint Inventory, Request Contract, Response Contract, Authentication, Explicit Business Rules, Specification Gaps, and Testing Considerations.
```

## 2. Endpoint inventory

| Method | Endpoint | Stated purpose | Authentication |
|---|---|---|---|
| GET | `/api/cart` | Retrieve the cart | Bearer JWT required for Cart & Orders APIs |
| POST | `/api/cart` | Add an item to the cart | Bearer JWT required for Cart & Orders APIs |

**Base URL:** `http://localhost:3000` (stated at the top of the API specification).

## 3. Request contract — POST `/api/cart`

The specification provides a JSON example with these fields:

| Field | Type illustrated by example | Required? | Constraints |
|---|---|---|---|
| `id` | Number | NOT SPECIFIED | NOT SPECIFIED |
| `name` | String | NOT SPECIFIED | NOT SPECIFIED |
| `price` | Number | NOT SPECIFIED | NOT SPECIFIED |
| `quantity` | Number | NOT SPECIFIED | NOT SPECIFIED |

The field types above are observed from the example only. The source does not explicitly declare JSON Schema types, required fields, nullability, numeric precision, or accepted ranges.

## 4. Authentication

- **EXPLICIT:** Cart & Orders APIs require `Authorization: Bearer <token>`.
- **NOT SPECIFIED in this section:** Exact error status/body for missing, malformed, invalid, or expired tokens.
- The assignment separately requires every request to carry `X-Student-Id: 23120184`. This is an HW06 submission requirement, not a header requirement stated in the FR-07 section of `api_specification.md`.

## 5. Response contract

| Endpoint | Success status | Success response schema |
|---|---|---|
| GET `/api/cart` | NOT SPECIFIED | NOT SPECIFIED |
| POST `/api/cart` | NOT SPECIFIED | NOT SPECIFIED |

The FR-07 section does not define the error response schema or status codes for validation/authentication failures.

## 6. Explicit business rules

The FR-07 section identifies the operations as retrieving a cart and adding an item to a cart. It does not explicitly define:

- whether adding an existing product increments quantity or creates another line;
- whether `quantity` must be positive, integer, or within a maximum;
- whether `price` must be positive or must match the catalog price;
- whether `id` must refer to an existing product;
- whether duplicate or missing fields are rejected;
- whether each user's cart must be isolated from other users;
- whether a cart can contain inactive or unavailable products.

These are test-design questions or specification gaps, not confirmed requirements from this section.

## 7. Specification gaps

| ID | Gap | Why it matters |
|---|---|---|
| GAP-01 | Requiredness of `id`, `name`, `price`, `quantity` is not declared | Missing-field tests have no explicit expected result |
| GAP-02 | Data types and nullability are not formally declared | Type and null tests need clarification |
| GAP-03 | Quantity range and integer constraint are absent | Zero, negative, decimal, and very large values are ambiguous |
| GAP-04 | Price constraints and source-of-truth are absent | Negative, zero, and client-tampered prices are ambiguous |
| GAP-05 | Product existence validation is absent | Unknown product IDs have no specified expected result |
| GAP-06 | Duplicate-product behavior is absent | Cannot assert merge-versus-separate-line based on this section alone |
| GAP-07 | GET/POST response schemas and status codes are absent | Response assertions cannot be fully derived |
| GAP-08 | Token failure behavior is absent | Exact expected error status/body is unspecified |
| GAP-09 | User cart isolation is not described | Cross-user access expectations need clarification |
| GAP-10 | SEC-01–SEC-07 are not enumerated in this FR-07 section | Security tests must be traced to the complete security requirements source before claiming coverage |

## 8. Testing considerations

1. Build positive tests from the documented endpoint, method, JWT requirement, and example request body.
2. Include negative tests for missing/invalid authentication, missing fields, invalid types, quantity boundaries, invalid product identifiers, duplicate products, and price manipulation as exploratory tests.
3. For tests whose expected behavior is not specified, label the expected result as **NEEDS CLARIFICATION** rather than inventing a definitive oracle.
4. Use observed implementation behavior as **Actual Result** only; do not treat it as the specification's expected behavior.
5. Keep specification conformance, exploratory robustness, and implementation bug hypotheses distinguishable in the test case sheet.

## 9. Review notes before proceeding

- Confirm whether there is another authoritative document in the repository that defines FR-07 validations or SEC-01–SEC-07. This `api_specification.md` section alone does not contain those details.
- The five manual tests already executed are implementation observations. They should be compared with the specification and source code during the audit phase, not silently converted into explicit specification requirements.

