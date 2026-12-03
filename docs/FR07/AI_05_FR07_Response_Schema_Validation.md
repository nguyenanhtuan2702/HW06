# AI-05 — FR-07 Response Schema Validation

- **Assignment:** HW06 — API Testing
- **Feature:** FR-07 — Shopping Cart
- **AI tool:** ChatGPT
- **Analysis date:** 2026-12-03
- **Primary API source:** `eshop-sut/api_specification.md`, Section 4 — Cart & Orders
- **Business requirements source:** `eshop-sut/README.md`, Section 4 — FR-07 Shopping Cart
- **Scope:** Response structure and schema-validation test design for `GET /api/cart` and `POST /api/cart`.

> Important: The API specification identifies the Cart endpoints and the POST request example, but does not define success/error response schemas or status codes for these two endpoints. Therefore, this document separates documented contract facts from response shapes observed during manual execution. Observed shapes are provisional test oracles, not confirmed normative API contracts.

## 1. Prompt used for AI-05 (reproducible prompt)

```text
Act as a Senior API Test Engineer for the EShop HW06 assignment.

Analyze response-schema validation for FR-07 Shopping Cart using:
1. api_specification.md, Section 4 — Cart & Orders.
2. README.md, Section 4 — FR-07 Shopping Cart.
3. The manual Postman observations provided in the conversation:
   - GET /api/cart returned [] for an empty cart.
   - GET /api/cart returned an array of cart-item objects showing id, name, price, quantity.
   - POST /api/cart success returned {"message":"Added to cart"}.
   - A request without JWT returned 401 with {"error":"Unauthorized"}.

Do not treat observed implementation behavior as documented requirements.

For each endpoint, identify:
- documented response status codes (if any);
- documented response JSON schema (if any);
- observed response examples;
- candidate schema properties and data types inferred from observed examples;
- required/optional properties only when explicitly supported;
- response-schema test ideas;
- gaps that prevent strict contract assertions.

Clearly label each finding as DOCUMENTED, OBSERVED, or NOT SPECIFIED.
Do not invent response fields, status codes, constraints, or strict additional-property rules.
Produce a Markdown report and a response-schema validation matrix.
```

*Audit note:* This is a reproducible prompt written to describe the AI-05 analysis task. It is not claimed to be a verbatim transcript of a separate user-entered prompt.

## 2. Endpoint inventory

| Method | Endpoint | Documented purpose | Authentication |
|---|---|---|---|
| GET | `/api/cart` | Retrieve the current cart | `Authorization: Bearer <token>` required |
| POST | `/api/cart` | Add an item to the cart | `Authorization: Bearer <token>` required |

The API specification does not state success status codes or response schemas for either Cart endpoint.

## 3. Documented response contract

| Endpoint / condition | Status code | Response schema | Classification |
|---|---|---|---|
| GET `/api/cart` success | NOT SPECIFIED | NOT SPECIFIED | NOT SPECIFIED |
| POST `/api/cart` success | NOT SPECIFIED | NOT SPECIFIED | NOT SPECIFIED |
| Missing/invalid/expired JWT | NOT SPECIFIED in the FR-07 API section | NOT SPECIFIED | NOT SPECIFIED |
| POST validation failure | NOT SPECIFIED | NOT SPECIFIED | NOT SPECIFIED |

The API specification documents the Cart authorization header and the POST request example (`id`, `name`, `price`, `quantity`), but does not document a response JSON example for either GET or POST.

## 4. Observed response shapes from manual Postman execution

The following are observations from the student's manual runs. They must not be represented as response contracts stated by the specification.

### 4.1 GET `/api/cart` — empty cart

Observed body:

```json
[]
```

Classification: **OBSERVED**. The API specification does not explicitly define the empty-cart response shape.

### 4.2 GET `/api/cart` — cart containing an item

Observed item shape:

```json
[
  {
    "id": 1,
    "name": "iPhone 15 Pro Max",
    "price": 30000000,
    "quantity": 2
  }
]
```

Classification: **OBSERVED**. The fields and example types are taken from the manual GET response. The API specification's POST request example uses the same field names, but that request example does not formally define the GET response schema.

### 4.3 POST `/api/cart` — successful add

Observed body:

```json
{
  "message": "Added to cart"
}
```

Observed status in the manual run: `200 OK`.

Classification: **OBSERVED**. The API specification does not define this status or response body.

### 4.4 Request without JWT

Observed status: `401 Unauthorized`.

Observed body:

```json
{
  "error": "Unauthorized"
}
```

Classification: **OBSERVED**. The Cart API specification requires a Bearer JWT but does not define the exact failure status/body.

## 5. Candidate schema inferred from observed examples

These candidate schemas can support exploratory response assertions while the formal response contract remains unspecified. They must be labeled **provisional / observed**, not authoritative.

### 5.1 Candidate GET response schema (non-empty cart)

```json
{
  "type": "array",
  "items": {
    "type": "object",
    "properties": {
      "id": { "type": "number" },
      "name": { "type": "string" },
      "price": { "type": "number" },
      "quantity": { "type": "number" }
    }
  }
}
```

Notes:
- The observed empty-cart response `[]` is compatible with an array schema.
- The observed item example contains `id`, `name`, `price`, and `quantity`.
- Do not assert `required` fields or `additionalProperties: false` as specification rules; neither is defined in the API specification.
- Do not assert integer-only or positive numeric constraints from the response schema alone. Those are separate business/data validation questions.

### 5.2 Candidate POST success response schema

```json
{
  "type": "object",
  "properties": {
    "message": { "type": "string" }
  }
}
```

Observed example: `{"message":"Added to cart"}`.

Notes:
- This is based on one observed success response.
- The API specification does not state whether `message` is required, whether other properties are allowed, or whether the success status must be 200.

### 5.3 Candidate authentication error response schema

```json
{
  "type": "object",
  "properties": {
    "error": { "type": "string" }
  }
}
```

Observed example: `{"error":"Unauthorized"}` with status `401` when no JWT was supplied.

Notes:
- This is a single observed unauthorized response.
- The API specification does not define the exact status or error schema for other token failure cases.

## 6. Response-schema validation matrix

| ID | Endpoint | Scenario | Validation idea | Oracle source | Status |
|---|---|---|---|---|---|
| SC-GET-01 | GET `/api/cart` | Empty cart | Confirm response is valid JSON and observed top-level array shape | Manual observation | Exploratory |
| SC-GET-02 | GET `/api/cart` | Non-empty cart | Confirm top-level array and observed item object shape | Manual observation | Exploratory |
| SC-GET-03 | GET `/api/cart` | Item property types | Check observed `id`, `name`, `price`, `quantity` types | Manual observation + POST example | Provisional |
| SC-GET-04 | GET `/api/cart` | Multiple items | Confirm every returned item follows the same observed shape | Manual observation | Exploratory |
| SC-POST-01 | POST `/api/cart` | Successful add | Confirm valid JSON object and observed string `message` | Manual observation | Exploratory |
| SC-POST-02 | POST `/api/cart` | No JWT | Confirm observed error object shape and capture status | Manual observation | Exploratory |
| SC-POST-03 | POST `/api/cart` | Invalid body | Capture actual error response; no formal schema assertion available | Specification gap | Needs clarification |

## 7. Business-rule assertion is separate from JSON schema

The SRS FR-07 states that adding the same product to the cart increases its quantity and does not create a new line. This is a business/data consistency assertion, not merely a JSON schema assertion.

Recommended assertion after adding the same product more than once:
- locate the product by its identifier;
- verify there is one cart line for that product;
- verify its quantity is the accumulated quantity.

This is a documented FR-07 business rule, unlike the exact GET response JSON schema, which remains undocumented.

## 8. Specification gaps identified

| Gap ID | Missing contract detail | Impact |
|---|---|---|
| SC-GAP-01 | GET success status code | Cannot derive exact status assertion from API spec |
| SC-GAP-02 | GET empty-cart response schema | `[]` is observed but not formally declared |
| SC-GAP-03 | GET non-empty response schema | Item fields, requiredness, types, and extra-field policy are undocumented |
| SC-GAP-04 | POST success status and body | `200` and `message` are observed only |
| SC-GAP-05 | Authentication error status/body | `401` and `error` are observed only |
| SC-GAP-06 | Validation error schemas | No documented error format for missing or invalid fields |
| SC-GAP-07 | Numeric constraints in response fields | No formal integer/range/precision rules for returned values |

## 9. Human review / AI limitations

1. The AI must not infer the API response contract from the request-body example alone.
2. Postman observations provide useful implementation evidence but do not replace the formal specification.
3. The candidate JSON schemas above are provisional and should be verified against the implementation or clarified with the API owner before being used as strict conformance oracles.
4. The SRS FR-07 duplicate-item rule is a documented business rule and should be tested separately from response-shape validation.
5. The current AI-05 work is analysis and test design; the schema checks have not all been automated or executed yet.

## 10. Sources

- API Specification, Section 4 — Cart & Orders: `https://github.com/ttbhanh/eshop-sut/blob/main/api_specification.md`
- System Requirements Specification, Section 4 — FR-07 Shopping Cart: `https://github.com/ttbhanh/eshop-sut/blob/main/README.md`
- Manual Postman observations supplied by the student in this conversation (GET empty/non-empty cart, POST success, and no-JWT response).

