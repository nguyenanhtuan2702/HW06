# AI-driven API Test Generator — Pseudocode

## Inputs
- API specification (Markdown / OpenAPI), including source/version
- Selected API / feature and endpoint(s)
- SRS/security requirements and test-design constraints
- Optional existing test cases and execution observations for duplicate detection

## Pseudocode

```text
FUNCTION GenerateApiTests(specification, requirements, selected_api, existing_cases):
    source_map = parse_sources(specification, requirements)
    endpoints = select_endpoints(source_map, selected_api)
    FOR each endpoint:
        contract = extract_method_path_params_schemas_auth_and_rules(endpoint)
        label each fact as REQUIREMENT, EXAMPLE, IMPLEMENTATION_OBSERVATION,
            or UNSPECIFIED
        partitions = derive_equivalence_classes_and_documented_boundaries(contract)
        states = derive_state_transitions_only_from_documented_rules(contract)
        security_ideas = map_security_requirements_to_non-destructive_checks(contract)
        candidates = combine_positive_negative_boundary_state_security_ideas(
            partitions, states, security_ideas)
        FOR each candidate:
            candidate.trace = cite_supporting_requirement_or_mark_exploratory()
            candidate.oracle = define_only_supported_expected_behavior()
            IF setup, oracle, or requirement is unclear:
                candidate.review_status = NEEDS_HUMAN_CLARIFICATION
            IF candidate duplicates existing_cases:
                revise_or_remove(candidate)
            candidate.execution = NOT_RUN
            candidate.evidence = PENDING
    RETURN structured_cases, source_map, assumptions, audit_log
END FUNCTION
```

## Design decisions to explain

- **Specification parsing:** Read the selected API section and relevant SRS clauses. Preserve the source section and distinguish a normative rule from an example or code observation.
- **Partitions and boundaries:** Derive classes only from documented types, constraints, and meaningful input variations. If no minimum, maximum, or response contract is stated, label the case exploratory rather than inventing a boundary.
- **Security mapping:** Link each security idea to an explicit security requirement and the route's actual trust boundary. Prefer non-destructive checks; a response alone does not prove a source-code property such as parameterized SQL.
- **Unspecified behavior:** Keep the test objective where useful, but mark its oracle or setup `NEEDS CLARIFICATION`. Do not convert an implementation observation into a requirement.
- **Output and review gate:** Export ID, scenario, preconditions, method, endpoint, headers, request, expected result, traceability, verdict, execution status, actual result, and evidence reference. A human must approve the design and oracle before execution; execution fields remain `NOT RUN` until a real run is recorded.
- **Diagram:** The assignment requires the student to draw and export `diagram.png` personally. This pseudocode is not a substitute for that self-drawn artifact.
