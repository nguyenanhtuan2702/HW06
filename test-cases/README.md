# Test Case Workbook

Use `HW06_Test_Cases.xlsx` to document all three APIs. The workbook has 40 rows each for FR-05 and FR-14, 45 rows for FR-07, and a summary sheet. The summary counts a test case only after its Title / Scenario cell is filled.

The workbook contains 35 AI candidate cases and five original-case proposals per API. FR-07 also contains five additional student-extension cases. The student accepted all proposed KEEP decisions and verdict sets as a batch on 2026-12-03; case-by-case edits were not requested. Do not treat a verdict as an execution result.

The full workbook run is recorded in `reports/newman/HW06_Workbook_All_Test_Cases_20261203.*`. All 125 cases have an execution status: 68 `PASS`, 15 `FAIL`, and 42 `BLOCKED`. `BLOCKED` means the request was attempted but the available API/SRS does not define a sufficiently clear expected result; it is not a pass or a failure. `NOT RUN` is reserved for cases that have not been attempted.

Do not assert undocumented status codes, response schemas, or business rules. Where the SUT/API sources do not define the oracle, keep the case marked `INCOMPLETE` or exploratory and request clarification; if executed without a defensible oracle, record the execution as `BLOCKED`.
