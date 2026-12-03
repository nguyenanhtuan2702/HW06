# AI Critique (200–300 words)

*Drafted with Claude Code from the project record at the student's request (see `AI_AUDIT.md`, Section 11.1); reviewed and submitted by the student.*

AI saved me a lot of time on the mechanical parts of this assignment. For FR-05, FR-07 and FR-14 it quickly listed equivalence partitions, boundary ideas, security checks and response shapes, and later helped me turn 125 workbook cases into a Postman collection, a Newman run and a GitHub Actions pipeline. Without it, writing one request and its assertions per case would have taken far longer.

Its weakness was the oracle. When the specification did not state a status code or validation rule, the AI marked the case INCOMPLETE or "record the response" instead of proposing a concrete expected result. Two real defects hid behind this: a single quote in the product search returned HTTP 500 with `SQLITE_ERROR` (SQL injection, BUG-01), and `POST /api/products` created a product without any token (BUG-02). Both were first left as BLOCKED, so the run looked cleaner than the system really was. The AI also suggested a SQL-like string as a cart security test, although the cart route never touches the database, and it missed the missing-price case.

I think this happened because the AI matched familiar testing vocabulary instead of tracing each case through the real code and the requirements, and because it avoided committing to an expected result when the specification was silent.

My lesson is that AI is a fast assistant, not an authority. Every case needs a concrete expected result with a cited source. I must read the code path before claiming security coverage, check every count and claim the AI reports against the actual files and runs, and keep test-design verdicts separate from execution results.
