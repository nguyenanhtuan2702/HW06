# Evidence Folder

Place genuine, unedited evidence in the matching folder:

- `pre-request/`: Postman console screenshot verifying `X-Student-Id: 23120184` is sent.
- `FR-05/`: Postman Desktop screenshots of key failing FR-05 cases (`<CaseID>_Response.png`, `<CaseID>_Tests.png`).
- `FR-07/`: genuine FR-07 request/result evidence; existing screenshots are present.
- `FR-14/`: Postman Desktop screenshots of key failing FR-14 cases (`<CaseID>_Response.png`, `<CaseID>_Tests.png`).
- `ci/pass/`: screenshot/link evidence for the passing GitHub Actions run.
- `ci/fail/`: screenshot/link evidence for the failing GitHub Actions run.
- `bugs/`: screenshots attached to genuine GitHub Issues.

Do not fabricate or modify evidence to imply a run or bug that did not occur.

Local Newman HTML/JSON/log reports are saved under `reports/newman/`; they are execution outputs, not screenshots. Screenshots must not show passwords or JWT values.
