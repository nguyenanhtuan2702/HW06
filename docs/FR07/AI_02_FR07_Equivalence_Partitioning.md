# AI-02 — FR-07 Equivalence Partitioning

- **Assignment:** HW06 — API Testing
- **Feature:** FR-07 — Shopping Cart
- **AI tool:** ChatGPT
- **Analysis date:** 2026-12-03
- **Source:** `eshop-sut/api_specification.md`, Section 4 — Cart & Orders
- **Previous step:** `AI_01_FR07_Specification_Analysis.md`

## 1. Objective

Partition the inputs for `POST /api/cart` into representative equivalence classes. The purpose is to reduce redundant tests while still covering materially different input conditions.

This analysis distinguishes three evidence levels:

- **EXPLICIT:** directly stated in the specification.
- **ILLUSTRATED:** shown by the specification's JSON example, but not established as a formal constraint.
- **EXPLORATORY / NEEDS CLARIFICATION:** useful robustness or business-rule test, but the specification does not define the expected behavior.

Do not treat an exploratory partition as a confirmed product requirement.

## 2. API under analysis

| Item | Value |
|---|---|
| Method | `POST` |
| Endpoint | `/api/cart` |
| Base URL | `http://localhost:3000` |
| Authentication | `Authorization: Bearer <token>` is required for Cart & Orders APIs (**EXPLICIT**) |
| Request content | JSON object example with `id`, `name`, `price`, `quantity` (**ILLUSTRATED**) |
| HW06 header | `X-Student-Id: 23120184` is required by the homework execution instructions, not by the FR-07 API contract itself |

Example from the specification (illustrative only):

```json
{
  "id": 1,
  "name": "Product A",
  "price": 100000,
  "quantity": 2
}
```

## 3. Equivalence partition matrix

### 3.1 Authentication token

The specification explicitly requires a Bearer JWT for Cart & Orders APIs. It does not define the precise status code or error body for authentication failures.

| Partition ID | Equivalence class | Representative input | Classification | Expected behavior / oracle |
|---|---|---|---|---|
| AUTH-01 | Valid, unexpired JWT | Valid User JWT in `Authorization: Bearer <token>` | EXPLICIT requirement; valid example condition | Request is authenticated; exact endpoint result depends on body validity |
| AUTH-02 | Authorization header missing | No `Authorization` header | EXPLORATORY negative partition under explicit JWT requirement | Must not be treated as authenticated; exact HTTP status/body NOT SPECIFIED |
| AUTH-03 | Bearer scheme missing or malformed | `Authorization: <token>` or `Authorization: Bearer` | EXPLORATORY | Must not be treated as authenticated; exact HTTP status/body NOT SPECIFIED |
| AUTH-04 | Invalid token | Random or modified token | EXPLORATORY | Must not be treated as authenticated; exact HTTP status/body NOT SPECIFIED |
| AUTH-05 | Expired token | Expired JWT | EXPLORATORY | Must not be treated as authenticated; exact HTTP status/body NOT SPECIFIED |

### 3.2 Product ID (`id`)

The example illustrates a numeric `id`. Requiredness, integer constraints, positive range, and product-existence validation are NOT SPECIFIED in the FR-07 section.

| Partition ID | Equivalence class | Representative input | Classification | Expected behavior / oracle |
|---|---|---|---|---|
| ID-01 | Numeric ID corresponding to an existing product | `1` | ILLUSTRATED / positive example | Use as a baseline request; success status/schema NOT SPECIFIED |
| ID-02 | Positive numeric ID not present in product catalog | `999999` | EXPLORATORY / NEEDS CLARIFICATION | Product-existence behavior NOT SPECIFIED |
| ID-03 | Zero | `0` | EXPLORATORY / NEEDS CLARIFICATION | ID range NOT SPECIFIED |
| ID-04 | Negative number | `-1` | EXPLORATORY / NEEDS CLARIFICATION | ID range NOT SPECIFIED |
| ID-05 | Decimal number | `1.5` | EXPLORATORY / NEEDS CLARIFICATION | Integer constraint NOT SPECIFIED |
| ID-06 | Numeric string | `"1"` | EXPLORATORY | Formal type validation NOT SPECIFIED; example only illustrates Number |
| ID-07 | Null | `null` | EXPLORATORY | Nullability NOT SPECIFIED |
| ID-08 | Field missing | Omit `id` | EXPLORATORY | Requiredness NOT SPECIFIED |
| ID-09 | Boolean / array / object | `true`, `[]`, `{}` | EXPLORATORY | Formal type validation NOT SPECIFIED |

### 3.3 Product name (`name`)

The example illustrates a string. Requiredness, trimming, case handling, maximum length, and allowed characters are NOT SPECIFIED.

| Partition ID | Equivalence class | Representative input | Classification | Expected behavior / oracle |
|---|---|---|---|---|
| NAME-01 | Non-empty string | `"Samsung Galaxy S24 Ultra"` | ILLUSTRATED / positive example | Baseline string input; success status/schema NOT SPECIFIED |
| NAME-02 | Empty string | `""` | EXPLORATORY / NEEDS CLARIFICATION | Empty-string validation NOT SPECIFIED |
| NAME-03 | Whitespace-only string | `"   "` | EXPLORATORY / NEEDS CLARIFICATION | Trimming/blank validation NOT SPECIFIED |
| NAME-04 | Null | `null` | EXPLORATORY | Nullability NOT SPECIFIED |
| NAME-05 | Field missing | Omit `name` | EXPLORATORY | Requiredness NOT SPECIFIED |
| NAME-06 | Non-string type | `123`, `true`, `[]`, `{}` | EXPLORATORY | Formal type validation NOT SPECIFIED; example only illustrates String |
| NAME-07 | Very long string / unusual characters | Long text; Unicode or punctuation | EXPLORATORY | Maximum length and character policy NOT SPECIFIED |

### 3.4 Price (`price`)

The example illustrates a numeric price. Currency, precision, positivity, maximum amount, and whether the server trusts or recalculates the client-supplied price are NOT SPECIFIED.

| Partition ID | Equivalence class | Representative input | Classification | Expected behavior / oracle |
|---|---|---|---|---|
| PRICE-01 | Positive numeric price | `28000000` | ILLUSTRATED / positive example | Baseline numeric input; success status/schema NOT SPECIFIED |
| PRICE-02 | Zero | `0` | EXPLORATORY / NEEDS CLARIFICATION | Price lower bound NOT SPECIFIED |
| PRICE-03 | Negative number | `-1` | EXPLORATORY / NEEDS CLARIFICATION | Price lower bound NOT SPECIFIED |
| PRICE-04 | Decimal number | `10.5` | EXPLORATORY / NEEDS CLARIFICATION | Decimal precision/scale NOT SPECIFIED |
| PRICE-05 | Numeric string | `"28000000"` | EXPLORATORY | Formal type validation NOT SPECIFIED; example only illustrates Number |
| PRICE-06 | Null | `null` | EXPLORATORY | Nullability NOT SPECIFIED |
| PRICE-07 | Field missing | Omit `price` | EXPLORATORY | Requiredness NOT SPECIFIED |
| PRICE-08 | Boolean / array / object | `true`, `[]`, `{}` | EXPLORATORY | Formal type validation NOT SPECIFIED |
| PRICE-09 | Very large number | `999999999999999` | EXPLORATORY | Maximum/overflow handling NOT SPECIFIED |

### 3.5 Quantity (`quantity`)

The example illustrates a numeric quantity. The specification does not explicitly state that quantity must be a positive integer, nor does it define a minimum or maximum.

| Partition ID | Equivalence class | Representative input | Classification | Expected behavior / oracle |
|---|---|---|---|---|
| QTY-01 | Positive integer | `1` or `2` | ILLUSTRATED / positive example | Baseline quantity; success status/schema NOT SPECIFIED |
| QTY-02 | Zero | `0` | EXPLORATORY / NEEDS CLARIFICATION | Minimum quantity NOT SPECIFIED |
| QTY-03 | Negative integer | `-1` | EXPLORATORY / NEEDS CLARIFICATION | Minimum quantity NOT SPECIFIED |
| QTY-04 | Positive decimal | `1.5` | EXPLORATORY / NEEDS CLARIFICATION | Integer constraint NOT SPECIFIED |
| QTY-05 | Negative decimal | `-1.5` | EXPLORATORY / NEEDS CLARIFICATION | Range and integer constraints NOT SPECIFIED |
| QTY-06 | Numeric string | `"2"` | EXPLORATORY | Formal type validation NOT SPECIFIED; example only illustrates Number |
| QTY-07 | Null | `null` | EXPLORATORY | Nullability NOT SPECIFIED |
| QTY-08 | Field missing | Omit `quantity` | EXPLORATORY | Requiredness NOT SPECIFIED |
| QTY-09 | Boolean / array / object | `true`, `[]`, `{}` | EXPLORATORY | Formal type validation NOT SPECIFIED |
| QTY-10 | Very large positive integer | `999999999` | EXPLORATORY | Maximum quantity NOT SPECIFIED |

### 3.6 Request body structure

| Partition ID | Equivalence class | Representative input | Classification | Expected behavior / oracle |
|---|---|---|---|---|
| BODY-01 | JSON object with illustrated fields | Object containing `id`, `name`, `price`, `quantity` | ILLUSTRATED | Baseline body shape |
| BODY-02 | Empty JSON object | `{}` | EXPLORATORY | Required fields NOT SPECIFIED |
| BODY-03 | JSON null | `null` | EXPLORATORY | Body schema NOT SPECIFIED |
| BODY-04 | JSON array | `[]` | EXPLORATORY | Body schema NOT SPECIFIED |
| BODY-05 | JSON primitive | `"text"`, `123`, `true` | EXPLORATORY | Body schema NOT SPECIFIED |
| BODY-06 | Malformed JSON | Invalid JSON syntax | EXPLORATORY | Parser behavior/status NOT SPECIFIED |

### 3.7 Repeated product addition

Duplicate handling is not defined in the FR-07 specification section. These partitions are exploratory and must not be presented as confirmed requirements unless another authoritative requirement is found.

| Partition ID | Equivalence class | Representative sequence | Classification | Expected behavior / oracle |
|---|---|---|---|---|
| DUP-01 | Add a product once | Add product ID `2` with quantity `1` | EXPLORATORY baseline | Establish initial cart state |
| DUP-02 | Add the same product again | Add product ID `2` a second time | EXPLORATORY / NEEDS CLARIFICATION | Merge vs separate line behavior NOT SPECIFIED in FR-07 section |
| DUP-03 | Add a different product | Add product ID `3` after ID `2` | EXPLORATORY | Cart line behavior NOT SPECIFIED in detail |

## 4. Summary of partitions

| Input dimension | Partition count | Notes |
|---|---:|---|
| Authentication | 5 | JWT requirement is explicit; exact failure responses are unspecified |
| Product ID | 9 | Only numeric example is illustrated; constraints are unspecified |
| Product name | 7 | Only string example is illustrated; constraints are unspecified |
| Price | 9 | Only numeric example is illustrated; constraints are unspecified |
| Quantity | 10 | Only numeric example is illustrated; range/integer constraints are unspecified |
| Body structure | 6 | JSON object is illustrated; formal schema is unspecified |
| Duplicate addition | 3 | Behavior is unspecified; exploratory tests only |
| **Total** | **49** | Partitions are not the same as test cases; select representative cases and avoid redundant combinations |

## 5. Mapping the five manual tests already executed

These are execution observations from the user's Postman session. They do not by themselves establish specification requirements.

| Manual test | Equivalence partition | Observed result | Classification note |
|---|---|---|---|
| Quantity = 0 | QTY-02 | `200 OK`; cart response showed quantity `0` | Exploratory result; quantity lower bound NOT SPECIFIED |
| Quantity = -1 | QTY-03 | `200 OK`; cart response showed quantity `-1` | Exploratory result; quantity lower bound NOT SPECIFIED |
| Same product added twice | DUP-02 | Two cart lines for product ID `2` were observed | Duplicate behavior NOT SPECIFIED in FR-07 section |
| Missing Product ID | ID-08 | `200 OK`; cart response showed an entry without `id` | Requiredness NOT SPECIFIED |
| Missing Quantity | QTY-08 | `200 OK`; cart response showed an entry without `quantity` | Requiredness NOT SPECIFIED |

## 6. Recommendations for selecting representative tests

1. Select at least one representative input from each materially different partition.
2. Do not combine multiple invalid values in one request when the goal is to identify which input condition causes the result.
3. Keep authentication partitions separate from body-validation partitions so that an authentication failure does not mask body behavior.
4. Use the successful illustrative request as the baseline, changing one input dimension at a time.
5. For every NOT SPECIFIED behavior, record the expected result as **NEEDS CLARIFICATION** until another authoritative requirement or source-code behavior is reviewed.
6. Keep actual Postman outcomes in the Actual Result column; do not copy observed implementation behavior into Expected Result.

## 7. Review before moving to AI-03

- Confirm whether any additional SRS, acceptance criteria, or security document defines required fields and validation constraints for FR-07.
- Confirm whether duplicate-product behavior is specified elsewhere.
- Use the partitions above as the basis for Boundary Value Analysis in AI-03.
- AI-02 produces equivalence classes, not the final 35 test cases.

## 8. Reproducible prompt template

```text
Act as a Senior API Test Engineer. Using the supplied EShop FR-07 Shopping Cart API specification and the prior specification analysis, perform Equivalence Partitioning for POST /api/cart.

Analyze these dimensions separately: JWT authentication, product id, product name, price, quantity, JSON body structure, and repeated product addition.

For each dimension, identify equivalence classes, representative values, and whether the class is EXPLICIT, ILLUSTRATED, or EXPLORATORY / NEEDS CLARIFICATION.

Do not invent validation rules. Do not treat an example as a formal schema. Do not assume missing fields must be rejected or duplicate products must be merged unless an authoritative requirement states so.

Return a Markdown matrix with partition ID, class, representative input, source status, and expected-behavior oracle. Map the five previously executed manual tests to the relevant partitions, but keep observed results separate from expected requirements. Do not generate the final 35 test cases yet.
```
