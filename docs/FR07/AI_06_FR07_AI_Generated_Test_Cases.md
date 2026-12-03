# AI-06 — FR-07 AI-Generated API Test Cases

> **Status update (2026-12-04):** This is a design record written before execution. Its `NOT RUN` / pending statements are historical. All 125 workbook cases were later executed from `postman/HW06_Collection.json` (78 PASS, 47 FAIL, 0 BLOCKED, 0 NOT RUN). Current results are in `test-cases/HW06_Test_Cases.xlsx`, `reports/newman/HW06_Full_Collection_20261203.*` and `docs/report.md` §6; bugs are in `docs/BUG_REPORTS.md`.

- **Assignment:** HW06 — API Testing
- **Feature:** FR-07 — Shopping Cart
- **AI tool:** ChatGPT
- **Generation date:** 2026-12-03
- **Count:** 35 AI-generated candidate test cases
- **Workbook:** `HW06_Test_Cases_FR07_5_Manual_plus_35_AI.xlsx`

> These are generated test designs, not executed tests. Actual Status, Actual Result, Verdict, Execution, and Evidence remain pending human review or real execution.

## 1. Prompt used

```text
Act as a Senior API Test Engineer for the EShop HW06 assignment.

Generate at least 35 distinct AI-generated API test cases for FR-07 Shopping Cart using the reviewed analysis from:
- AI-01 Specification Analysis
- AI-02 Equivalence Partitioning
- AI-03 Boundary Value Analysis
- AI-04 Security Testing
- AI-05 Response Schema Validation

Authoritative sources:
- api_specification.md, Section 4: GET /api/cart, POST /api/cart, Bearer JWT requirement and illustrated POST body.
- README.md, FR-07: adding the same product increases quantity rather than creating a new cart line.
- README.md, FR-06: product-detail quantity input accepts positive integers with a minimum of 1.
- README.md, SEC-02, SEC-04, SEC-05: valid JWT, escaped user-supplied text in UI, parameterized SQL queries.

Rules:
1. Produce at least 35 unique cases covering positive functional behavior, GET/POST, auth, input partitions, exploratory validation, state consistency, and response-schema candidates.
2. Do not duplicate the five already executed manual cases: quantity=0, quantity=-1, duplicate product, missing product ID, and missing quantity. Keep those as possible human-added cases if AI misses them.
3. For every test, provide ID, title, preconditions, method, endpoint, headers, request body, expected status, expected response/oracle, technique/partition, security/state focus, and notes.
4. Separate EXPLICIT requirements, ILLUSTRATED examples, OBSERVED Postman behavior, and EXPLORATORY/NEEDS CLARIFICATION.
5. Do not invent status codes or schemas absent from the sources. For exploratory cases, state that the expected status or validation policy is NOT SPECIFIED and record actual behavior during execution.
6. Do not fabricate Actual Status, Actual Result, Verdict, Execution, or evidence. Leave those fields blank/pending until human audit or real execution.
7. Use only harmless test values. Use an inert HTML-like marker for safe-rendering verification, not executable script content.
8. Ensure the set is distinct and traceable, not 35 trivial variations of one request.

Return exactly 35 candidate tests and a concise coverage summary.
```

## 2. Coverage summary

| Group | Test cases | Count |
|---|---|---:|
| Response-shape candidates / positive GET-POST | TC_FR07_AI_001–008 | 8 |
| JWT authentication and token handling | TC_FR07_AI_009–015 | 7 |
| Exploratory cart ownership/isolation | TC_FR07_AI_016–017 | 2 |
| Product ID partitions | TC_FR07_AI_018–023 | 6 |
| Product name partitions / safe rendering | TC_FR07_AI_024–027 | 4 |
| Price partitions | TC_FR07_AI_028–031 | 4 |
| Additional quantity partitions | TC_FR07_AI_032–035 | 4 |
| **Total** |  | **35** |

## 3. Traceability and limitations

- `GET /api/cart`, `POST /api/cart`, and the Bearer JWT requirement are explicitly listed in API Specification Section 4.1–4.2.
- The POST request example illustrates `id`, `name`, `price`, and `quantity`; it does not define requiredness, nullability, ranges, or response schemas.
- SRS FR-07 explicitly states that adding the same product increases its quantity rather than creating a new row. This scenario was intentionally not duplicated in AI-generated cases because it was already executed manually.
- SRS FR-06 states that product-detail quantity input accepts a positive integer with minimum 1. API-side quantity validation for POST `/api/cart` is not fully specified.
- SRS SEC-02 requires valid JWT for security-sensitive APIs. Exact Cart authentication error statuses and bodies are not defined in the API Specification.
- SRS SEC-04 requires user-supplied data to be escaped on UI rendering; the inert markup-marker case requires UI verification, not Postman alone.
- SEC-05 parameterized-query assurance requires source inspection; a black-box request alone cannot prove parameter binding.
- Cart isolation between two users is exploratory because FR-07 does not expressly define the ownership rule.
- The five manual cases already recorded in the workbook are deliberately kept separate from these 35 AI-generated candidates: quantity=0, quantity=-1, duplicate product, missing product ID, and missing quantity.

## 4. Review status

- All 35 cases are present in the FR07_Cart worksheet.
- `Verdict` is blank pending human audit (VALID / INVALID / INCOMPLETE).
- `Execution` is set to `NOT RUN`.
- Actual results and evidence are intentionally blank.
- The five manual cases remain unchanged.

## 5. Source references

- API Specification Section 4 — Cart & Orders: https://github.com/ttbhanh/eshop-sut/blob/main/api_specification.md
- SRS FR-06 and FR-07; SEC-02, SEC-04, SEC-05: https://github.com/ttbhanh/eshop-sut/blob/main/README.md