# AI Audit Report — HW06 API Testing

## 1. AI Usage Declaration

I use AI tools for the following task in HW06:
- Analyzing the EShop API specification for FR-07 — Shopping Cart.
- Identifying documented API behavior, request information, authentication requirements, and specification gaps.
- Preparing a structured Markdown analysis to support the subsequent test-design stages.

All AI-generated content must be reviewed against the original API specification and the EShop implementation. The student remains responsible for the correctness of the final test cases and conclusions.

## 2. Interaction Log

### Interaction FR07-AI-01 — API Specification Analysis

| Field | Record |
|---|---|
| AI tool | ChatGPT (OpenAI) |
| Date | 2026-12-03 |
| Time | Not captured in the saved audit artifact. Add the exact local time from the chat history before final submission; do not estimate it. |
| Assignment / feature | HW06 — FR-07 Shopping Cart |
| Task | Analyze the FR-07 section of the EShop API specification before generating test cases. |
| Source provided / used | `eshop-sut/api_specification.md`, Section 4 — Cart & Orders; repository: https://github.com/ttbhanh/eshop-sut/blob/main/api_specification.md |
| Output artifact | `docs/FR07/AI_01_FR07_Specification_Analysis.md` |

#### Actual user instruction in the conversation

> oke sang phần ai đi cho fr-07 đi

The request was made in the context of starting the AI-assisted test-design phase for FR-07. ChatGPT then inspected the referenced EShop API specification and produced a source-based analysis. No separate user-authored, verbatim prompt was pasted for this analysis.

#### AI output summary

ChatGPT produced an analysis covering:
1. The two Cart endpoints documented in the source: `GET /api/cart` and `POST /api/cart`.
2. The JWT Bearer authentication requirement for Cart & Orders APIs.
3. The POST request example fields: `id`, `name`, `price`, and `quantity`.
4. A distinction between data types illustrated by the JSON example and formally specified validation constraints.
5. Response status codes and response schemas marked as not specified where the source did not define them.
6. Specification gaps, including requiredness and constraints for request fields, quantity and price rules, product existence, duplicate-product behavior, response schemas, token failure behavior, and user-cart isolation.
7. Testing considerations, including the need to distinguish documented requirements from exploratory tests and observed implementation behavior.

#### Human review and disposition

- The analysis was checked against the referenced `api_specification.md` section.
- The analysis explicitly labels items as `EXPLICIT`, `ILLUSTRATED`, or `NOT SPECIFIED` instead of treating an example as a complete validation contract.
- The student must verify the source section and any other authoritative requirements (including the full security requirements) before using the analysis as the final expected-result oracle.
- The analysis is a planning artifact; it is not itself the final set of 35 AI-generated test cases.

## 3. Important Audit Note About the Prompt Template

The file `AI_01_FR07_Specification_Analysis.md` contains a reusable prompt template. That template is labeled in the file as a template, not a verbatim transcript of the prompt actually entered in this conversation. It must therefore not be represented as the exact prompt used for Interaction FR07-AI-01.

For future AI interactions (AI-02 onward), record the exact prompt submitted, the AI tool, date and local time, and the resulting output artifact. Save the actual AI outputs alongside this audit report.


