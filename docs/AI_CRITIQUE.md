# AI Critique — Suggested Draft (200–300 words)

**Human review required:** This is a proposed first-person draft based on the saved FR-07 analysis and observations. Edit it to match your own experience before submitting; it is not represented as student-approved or student-authored.

During this assignment, AI was useful for organizing FR-07 into equivalence partitions, security ideas, and response-shape checks, but its coverage was not automatically reliable. The clearest mistake was the first proposed STU_FR07_002: it used SQL-like text in a Cart product name as if that could demonstrate parameterized-query protection. The Cart route stores cart data in memory and does not issue a database write, so this test could not establish SEC-05. I replaced it with a client-supplied userId ownership-spoofing scenario, which directly checks that identity comes from the JWT. The AI-generated suite also omitted a missing-price case; the extension separates an omitted JSON property from an explicit null price. The 35-case audit draft marked 26 VALID and 9 INCOMPLETE, especially where response schemas, expired-token setup, ownership rules, and UI rendering lacked a documented oracle.

The failure happened because AI optimized for familiar security vocabulary and field partitions rather than tracing each proposed test through the actual Cart implementation and requirement text. A SQL-looking string sounds relevant, but without a SQL sink it proves little. The prompt also initially emphasized test generation more than implementation-aware threat mapping.

I learned to use AI as a test-design assistant, not an authority. I should trace every assertion to a requirement or label it exploratory, inspect the relevant code path before claiming security coverage, distinguish missing from null, and keep execution evidence separate from design verdicts. For FR-05 and FR-14, the new cases remain unexecuted proposals; their statuses are not results.

**Word count:** 242
