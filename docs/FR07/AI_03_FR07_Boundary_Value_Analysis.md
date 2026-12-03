# AI-03 — FR-07 Boundary Value Analysis (BVA)

- **Assignment:** HW06 — API Testing
- **Feature:** FR-07 — Shopping Cart
- **AI tool:** ChatGPT
- **Analysis date:** 2026-12-03
- **Source specification:** `eshop-sut/api_specification.md`, Section 4 — Cart & Orders
- **Previous analyses:** `AI_01_FR07_Specification_Analysis.md`, `AI_02_FR07_Equivalence_Partitioning.md`
- **Target endpoint:** `POST /api/cart`

## 1. Objective

Apply Boundary Value Analysis to the input dimensions identified during AI-02. BVA is most reliable when a specification defines a minimum, maximum, or length constraint. The FR-07 API specification provides an example request but does **not** define numeric ranges, string-length limits, or formal JSON field constraints.

Therefore, this document separates:

- **Specified boundary:** explicitly defined by the source. No numeric or string-length boundary was found for the FR-07 request fields.
- **Illustrative value:** a value appearing in the specification's example request.
- **Exploratory candidate boundary:** a useful probe around a plausible edge (for example, zero versus a positive quantity), but not a confirmed requirement.
- **Unavailable boundary:** a boundary that cannot be calculated because the specification does not define the relevant limit.

Do not report exploratory candidates as confirmed requirement-based pass/fail tests until an authoritative requirement or acceptance criterion defines the expected behavior.

## 2. Source facts and limitations

The FR-07 section defines:

- `GET /api/cart` to retrieve the cart.
- `POST /api/cart` to add an item to the cart.
- `Authorization: Bearer <token>` for Cart & Orders APIs.
- A sample POST body containing `id`, `name`, `price`, and `quantity`.

The example values are `id: 1`, `name: "Sản phẩm A"`, `price: 100000`, and `quantity: 2`.

The FR-07 section does **not** define:

- minimum or maximum values for `id`, `price`, or `quantity`;
- whether `id` and `quantity` must be integers;
- whether `price` can contain decimal values or its precision/scale;
- minimum or maximum length for `name`;
- whether any request-body field is formally required or nullable;
- a maximum request-body size;
- exact success or validation-error status codes and response schemas.

Consequently, a complete formal BVA set cannot be derived from this API specification alone.

## 3. Baseline request for one-variable-at-a-time probes

Use the following specification example as the baseline payload. When changing one field for a boundary probe, keep the other fields unchanged. Use a valid JWT and the HW06-required `X-Student-Id: 23120184` header during execution.

```json
{
  "id": 1,
  "name": "Sản phẩm A",
  "price": 100000,
  "quantity": 2
}
```

The baseline is illustrative; the specification does not define the success status or response schema for this endpoint.

## 4. Candidate boundary analysis

### 4.1 Quantity

The example illustrates `quantity = 2`, but the specification does not define a minimum, maximum, or integer constraint.

A common candidate hypothesis is that a quantity lower bound might be 1. This is **not** a documented FR-07 rule. The following values are exploratory probes around that candidate boundary:

| Probe ID | Value | Hypothetical relationship if minimum were 1 | Source status | Expected-result oracle |
|---|---:|---|---|---|
| BVA-QTY-01 | `0` | One below candidate minimum | EXPLORATORY | NEEDS CLARIFICATION; minimum not specified |
| BVA-QTY-02 | `1` | At candidate minimum | EXPLORATORY | NEEDS CLARIFICATION; minimum not specified |
| BVA-QTY-03 | `2` | One above candidate minimum; also the example value | ILLUSTRATED / EXPLORATORY | Baseline example only; success contract not specified |
| BVA-QTY-04 | `-1` | Below candidate minimum | EXPLORATORY | NEEDS CLARIFICATION; minimum not specified |

**Upper boundary:** unavailable. No maximum quantity is documented, so `max-1`, `max`, and `max+1` cannot be calculated responsibly. A very large value may be used later as a robustness/stress probe, but it must not be labelled a maximum-boundary test without a specified maximum.

**Integer boundary:** the example uses an integer, but there is no formal integer constraint. Decimal values such as `1.5` belong to exploratory type/partition testing unless an integer rule is confirmed; they are not a defined numeric boundary from this specification.

### 4.2 Price

The example illustrates `price = 100000`. No minimum, maximum, currency precision, or scale is specified.

| Probe ID | Value | Purpose | Source status | Expected-result oracle |
|---|---:|---|---|---|
| BVA-PRICE-01 | `-1` | Probe below a candidate zero lower edge | EXPLORATORY | NEEDS CLARIFICATION; lower bound not specified |
| BVA-PRICE-02 | `0` | Probe candidate zero edge | EXPLORATORY | NEEDS CLARIFICATION; zero-price policy not specified |
| BVA-PRICE-03 | `1` | Small positive comparison value | EXPLORATORY | No formal minimum or unit precision specified |
| BVA-PRICE-04 | `100000` | Specification example baseline | ILLUSTRATED | Example value only; response contract not specified |

**Upper boundary and decimal precision:** unavailable. The source does not define a maximum price, currency unit, or number of decimal places. Do not invent `max-1`, `max`, `max+1`, or a cents-based boundary.

### 4.3 Product ID (`id`)

The example illustrates `id = 1`. The source does not declare the valid ID range, integer constraint, or whether the identifier must correspond to an existing product.

| Probe ID | Value | Purpose | Source status | Expected-result oracle |
|---|---:|---|---|---|
| BVA-ID-01 | `0` | Probe a candidate lower edge | EXPLORATORY | NEEDS CLARIFICATION; ID range not specified |
| BVA-ID-02 | `1` | Specification example; also observed product ID in manual exploration | ILLUSTRATED / observed test data | Validity depends on catalog and implementation; formal ID range not specified |
| BVA-ID-03 | `2` | Adjacent positive example from observed catalog test data | OBSERVED TEST DATA | Not a documented numeric boundary |

**Upper boundary:** unavailable. The specification does not define a maximum ID or ID-generation range. A large or nonexistent ID is an equivalence/robustness probe, not a valid maximum-boundary test.

### 4.4 Product name (`name`)

The example illustrates a non-empty string (`"Sản phẩm A"`). No minimum or maximum string length is documented.

| Probe ID | Value | Length | Purpose | Source status | Expected-result oracle |
|---|---|---:|---|---|---|
| BVA-NAME-01 | `""` | 0 | Empty-string candidate lower edge | EXPLORATORY | NEEDS CLARIFICATION; minimum length not specified |
| BVA-NAME-02 | `"A"` | 1 | Small non-empty string | EXPLORATORY | No minimum length documented |
| BVA-NAME-03 | `"AB"` | 2 | Adjacent length comparison | EXPLORATORY | No minimum length documented |
| BVA-NAME-04 | `"Sản phẩm A"` | 10 characters (including spaces) | Specification example baseline | ILLUSTRATED | Example value only |

**Upper length boundary:** unavailable. Do not arbitrarily assume a database column limit such as varchar(255). A long-string robustness test can be designed after inspecting an authoritative schema or accepting it as exploratory, but it is not a specification-derived maximum BVA test.

### 4.5 Request-body size and structure

No request-body byte-size limit is documented. Empty body, `null`, arrays, primitives, malformed JSON, and missing fields are covered by equivalence-partition or parser/structure tests in AI-02; they are not numeric boundary tests unless a size limit is specified.

| Area | Boundary status | Action |
|---|---|---|
| Maximum JSON body size | NOT SPECIFIED | Do not define max-size BVA values yet |
| Minimum body size | NOT SPECIFIED | Use AI-02 body-structure partitions |
| Required fields | NOT SPECIFIED | Keep missing-field cases as exploratory partitions |

### 4.6 Authentication token

JWT validity categories (valid, missing, malformed, invalid, expired) are equivalence partitions from AI-02, not numeric BVA for this endpoint. Token lifetime and expiry tolerance are not specified in the FR-07 section, so time-boundary values around token expiry cannot be derived from this source.

## 5. Boundary probe matrix summary

| Input | Candidate lower-edge probes | Upper edge | Formal BVA possible from FR-07 spec? |
|---|---|---|---|
| `quantity` | `0`, `1`, `2` (hypothesis: minimum 1) | NOT SPECIFIED | No; exploratory lower-edge probes only |
| `price` | `-1`, `0`, `1` (candidate zero edge) | NOT SPECIFIED | No; exploratory probes only |
| `id` | `0`, `1`, `2` (candidate identifier edge) | NOT SPECIFIED | No; example and observed data only |
| `name` length | `0`, `1`, `2` characters | NOT SPECIFIED | No; exploratory length probes only |
| Request body size | NOT SPECIFIED | NOT SPECIFIED | No |
| JWT expiry time | Token categories only | Lifetime NOT SPECIFIED | No; use equivalence partitions |

## 6. Mapping to the five manual observations

The following are actual observations from the user's Postman exploration. They are not proof of a specification-defined expected result.

| Manual test | Related AI-02 partition | Related AI-03 analysis | Observed result | Interpretation |
|---|---|---|---|---|
| `quantity = 0` | QTY-02 | BVA-QTY-01 | `200 OK`; cart response showed quantity `0` | The implementation accepted and persisted the value; the FR-07 specification does not define the minimum quantity |
| `quantity = -1` | QTY-03 | BVA-QTY-04 | `200 OK`; cart response showed quantity `-1` | The implementation accepted and persisted the value; the FR-07 specification does not define the minimum quantity |
| Same product added twice | DUP-02 | Not a numeric/length boundary | Two cart lines for product ID `2` were observed | Duplicate-handling behavior is a business-rule question, not BVA; FR-07 section does not define merge behavior |
| Missing Product ID | ID-08 | Not a numeric boundary | `200 OK`; response/cart contained an entry without `id` | Missing-field/requiredness partition, not BVA; requiredness is not specified |
| Missing Quantity | QTY-08 | Not a numeric boundary | `200 OK`; response/cart contained an entry without `quantity` | Missing-field/requiredness partition, not BVA; requiredness is not specified |

## 7. Recommendations and next steps

1. Keep the candidate values above as exploratory test data until an authoritative requirement defines the valid ranges.
2. Do not report quantity `0` or `-1` as a confirmed specification violation based only on the FR-07 API specification section. Record the observed implementation behavior and raise a clarification question about the intended quantity domain.
3. Do not calculate upper-bound tests until the specification, database schema, or acceptance criteria provide an explicit maximum.
4. Keep BVA separate from equivalence partitioning: missing fields, wrong JSON types, invalid JWT categories, and duplicate-item sequences are not numeric/length boundary tests.
5. During AI-06 test-case generation, include exploratory candidates but mark their expected result as **NEEDS CLARIFICATION** unless another authoritative source supplies the oracle.

## 8. Prompt used for AI-03

```text
Continue the HW06 API Testing analysis for EShop FR-07 Shopping Cart.

Act as a Senior API Test Engineer. Using the FR-07 API specification analysis from AI-01 and the equivalence partitions from AI-02, perform Boundary Value Analysis for POST /api/cart.

Analyze id, name, price, quantity, request-body size/structure, and JWT expiry only where a boundary is defined.

For each candidate boundary:
- identify the boundary and values immediately below, at, and above it where possible;
- state whether the boundary is EXPLICIT, ILLUSTRATED, or EXPLORATORY;
- distinguish formal specification boundaries from hypotheses;
- identify upper or lower boundaries that cannot be calculated because no limit is specified;
- keep other request fields fixed to the baseline example when describing one-variable-at-a-time probes.

Do not invent min/max values, string limits, price precision, quantity constraints, or token lifetime. Do not classify missing-field, wrong-type, authentication-category, or duplicate-product tests as BVA when they are better handled by equivalence partitioning or business-rule testing.

Map the five previously executed manual observations to the relevant analysis while keeping Actual Result separate from the expected-result oracle.

Return a structured Markdown report. Do not generate the final 35 test cases yet.
```

## 9. Human review notes

- The strongest conclusion is a limitation: the FR-07 specification does not provide the numeric or string-length limits needed for formal BVA.
- The values `0`, `1`, and `2` for quantity are useful exploratory probes around a plausible lower-edge hypothesis, but `1` is not a confirmed minimum in this source.
- Values `-1`, `0`, and `1` for price, and `0`, `1`, and `2` for ID, are candidate probes only; do not treat them as documented boundaries.
- No upper boundary is available for ID, price, quantity, name length, body size, or JWT lifetime.
- The manual results are implementation observations and must not be used to silently fill missing specification rules.
