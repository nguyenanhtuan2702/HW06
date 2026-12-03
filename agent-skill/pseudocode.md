# AI-driven API Test Generator — Pseudocode

## Inputs
- API specification (Markdown / OpenAPI): TODO
- Selected API / feature: TODO
- Testing techniques and constraints: TODO

## Pseudocode

```text
FUNCTION GenerateApiTests(specification, selected_api):
    1. Parse the specification and identify the selected endpoint(s).
    2. Extract HTTP method, path, parameters, request schema, response schema,
       authentication/authorization rules, and documented business constraints.
    3. Partition each input domain into valid, invalid, and boundary classes.
    4. Identify state-dependent behavior and permitted/forbidden transitions.
    5. Map applicable security requirements to test ideas.
    6. Generate positive, negative, boundary, security, and schema test cases.
    7. Attach each test case to a specification clause and expected result.
    8. Flag assumptions or missing specification details for human review.
    9. Export structured test cases (CSV / Excel / Postman-compatible format).
    10. Human reviewer audits, corrects, and approves the generated cases.
    11. Return the reviewed test suite and generation/audit metadata.
END FUNCTION
```

## Design decisions to explain

- How the specification is parsed: TODO
- How partitions and boundaries are derived: TODO
- How security requirements are mapped: TODO
- How unsupported assumptions are flagged: TODO
- Output schema and human review gate: TODO
