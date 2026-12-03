# AI-driven API Test Generator — Pseudocode

Given the SUT's API specification, the generator produces API test cases automatically, with a person approving every oracle before anything is executed. This file is the design reference for the self-drawn diagram (`diagram.png`).

## Inputs
- API specification (Markdown / OpenAPI), including source and version
- Selected API / feature and its endpoint(s)
- SRS functional requirements and security requirements (SEC-01 … SEC-07)
- Optional: existing test cases (for duplicate detection) and SUT source code (for trust-boundary checks)
- Coverage targets: at least 35 cases per API, covering partitions, state transitions, security, and schema

## Legend
- `[AI]` — a step done by an LLM, with its own focused prompt (one technique per prompt, never one generic "generate all tests" prompt)
- `[CODE]` — a deterministic step done by ordinary code
- `[HUMAN]` — a step that needs the student / tester

## Pseudocode

```text
FUNCTION GenerateApiTests(spec, requirements, selected_api, existing_cases, sut_source):

    # ---------- 1. Understand the sources ----------
    source_map = [CODE] parse_sources(spec, requirements)            # keep section ids for traceability
    endpoints  = [CODE] select_endpoints(source_map, selected_api)

    FOR each endpoint IN endpoints:
        contract = [AI] extract_contract(endpoint)                   # method, path, params, body, auth, rules
        [AI] label each fact as REQUIREMENT | EXAMPLE | IMPLEMENTATION_OBSERVATION | UNSPECIFIED

        # ---------- 2. One focused prompt per technique ----------
        partitions = [AI] equivalence_partitions(contract)           # every parameter, valid + invalid classes
        boundaries = [AI] boundary_values(contract, partitions)      # only documented limits; others exploratory
        states     = [AI] state_transitions(contract)                # e.g. add -> add same product -> read cart
        security   = [AI] security_checks(contract, SEC-01..SEC-07,  # SQL injection, IDOR, role escalation,
                                          sut_source)                #   auth scheme, error disclosure
        schema     = [AI] response_schema(contract)                  # JSON Schema built from spec bodies/examples

        candidates = [AI] combine(partitions, boundaries, states, security, schema)

        # ---------- 3. Make every candidate testable ----------
        FOR each candidate IN candidates:
            candidate.trace  = [CODE] cite_source(candidate, source_map)
            candidate.oracle = [AI] concrete_expected_result(candidate)
                               # status range + body/state check + schema; never "record the response"
            candidate.oracle_source = SPEC | SRS | SEC | RFC | NONE
            IF candidate duplicates existing_cases:
                [CODE] merge_or_drop(candidate)

        # ---------- 4. Coverage check (loop back if short) ----------
        WHILE [CODE] coverage(candidates) < targets:                 # >= 35 cases; all 4 categories present
            candidates += [AI] generate_missing(contract, gaps(candidates, targets))

    # ---------- 5. Human review gate ----------
    FOR each candidate:
        candidate.verdict = [HUMAN] review(candidate)                # VALID | INVALID | INCOMPLETE
        IF verdict == INVALID:
            [HUMAN] fix_or_remove(candidate)
        IF verdict == INCOMPLETE OR candidate.oracle_source == NONE:
            candidate.oracle = [HUMAN] correct_oracle(candidate)     # pick a requirement-based expectation
    extra_cases = [HUMAN] add_cases_ai_missed()                      # >= 5, esp. security and state
    approved = candidates + extra_cases

    # ---------- 6. Export ----------
    [CODE] write_workbook(approved)                                  # Excel: one row per case
    collection = [CODE] build_postman_collection(approved)           # one request per case, X-Student-Id
                                                                     #   pre-request script, assertions
    # ---------- 7. Execute and feed back ----------
    run = [CODE] newman_run(collection, sut_url)
    FOR each case IN approved:
        case.execution = PASS IF all its assertions passed ELSE FAIL
        case.evidence  = link_to(run.report, case.id)
    FOR each FAIL:
        IF [HUMAN] confirm_against_requirement(case):
            [CODE] draft_bug_report(case)                            # steps, expected, actual, evidence
        ELSE:
            go back to step 5 (the oracle was wrong)

    [CODE] write_audit_log(prompts, ai_outputs, human_decisions)
    RETURN approved, run, bug_reports, audit_log
END FUNCTION
```

## Design decisions to explain

- **One technique per prompt.** Separate prompts for partitions, boundaries, state transitions, security, and schema keep each AI answer focused and easy to audit. A single generic prompt produced shallow, vocabulary-driven cases.
- **Fact labelling.** Each contract fact is marked REQUIREMENT, EXAMPLE, IMPLEMENTATION_OBSERVATION, or UNSPECIFIED, so that a code observation or an example body is never silently turned into a requirement.
- **Every case needs a concrete oracle.** "Record the response" oracles hid real bugs in this assignment: the SQL injection in product search (BUG-01) and product creation without a token (BUG-02) were first left as exploratory/BLOCKED. The generator therefore always proposes a concrete expected result and states its source; when no source exists, a person must decide before execution.
- **Security mapping uses the trust boundary.** Each security idea is tied to a SEC requirement and to how the route actually handles input (e.g. string-built SQL, missing role check, unchecked `Bearer` scheme). A response can reveal a defect (HTTP 500 with `SQLITE_ERROR`), but a passing response alone does not prove a property such as parameterized SQL.
- **Schema validation is a first-class output.** JSON Schemas are built from the specification's bodies and examples and asserted on every relevant response.
- **Coverage loop.** Generation repeats for the missing categories until the targets are met (at least 35 cases per API, all four categories).
- **Human review gate.** No case runs before a person has labelled it VALID / INVALID / INCOMPLETE, corrected incomplete oracles, and added cases the AI missed.
- **Execution feedback.** Each case maps to one Postman request named by its ID. A FAIL becomes a bug report only after a person confirms it against a requirement; otherwise the oracle goes back to review.
- **Audit log.** Prompts, AI outputs, and human decisions are logged automatically for the AI Audit Report.
- **Diagram.** The assignment requires the student to design, draw, and export `diagram.png` personally. This pseudocode is a reference, not a substitute for the self-drawn diagram.
