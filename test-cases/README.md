# Test Case Workbook

`HW06_Test_Cases.xlsx` documents all three APIs: 40 rows for FR-05, 45 for FR-07, 40 for FR-14, and a `Summary` sheet whose counts are formulas over the three sheets.

Each API has 35 AI candidate cases and five student-added cases; FR-07 also keeps five earlier manually designed cases. The student accepted the proposed KEEP decisions and verdict sets as a batch on 2026-12-03. The verdict column (`VALID / INVALID / INCOMPLETE`) rates the AI test design; it is not an execution result.

**Oracles.** Column *Expected Response / Schema* starts with "Automated oracle (Newman)": the exact assertions run for that case. The original design note follows it. For INCOMPLETE cases this oracle is the audit correction (rationale in `docs/report.md` §4).

**Execution.** Every case maps to one request in `postman/HW06_Collection.json` whose name starts with the Test Case ID. The current statuses come from `reports/newman/HW06_Full_Collection_20261203.html`: a case is `PASS` when all of its assertions passed, otherwise `FAIL`.

| Sheet | Cases | PASS | FAIL | Bugs |
|---|---:|---:|---:|---:|
| FR05_Product | 40 | 36 | 4 | 2 |
| FR07_Cart | 45 | 19 | 26 | 5 |
| FR14_Category | 40 | 23 | 17 | 5 |
| **Total** | **125** | **78** | **47** | **12** |

The *Notes* column links each failing case to its bug (`BUG-01` … `BUG-12`, see `docs/BUG_REPORTS.md`) and records the previous status when it changed.
