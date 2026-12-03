# Evidence Folder

Place genuine, unedited evidence in the matching folder:

- `pre-request/`: Postman console screenshot verifying `X-Student-Id: 23120184` is sent.
- `FR-05/`: genuine FR-05 Postman/application evidence; currently pending.
- `FR-07/`: genuine FR-07 request/result evidence; existing screenshots are present.
- `FR-14/`: genuine FR-14 Postman/application evidence; currently pending.
- `ci/pass/`: screenshot/link evidence for the passing GitHub Actions run.
- `ci/fail/`: screenshot/link evidence for the failing GitHub Actions run.
- `bugs/`: screenshots attached to genuine GitHub Issues.

Do not fabricate or modify evidence to imply a run or bug that did not occur.

Local Newman HTML/JSON/log reports are saved under `reports/newman/`; they are execution outputs, not screenshots. The available Computer Use interface can display Postman but does not provide a supported way to save genuine desktop screenshots into these evidence folders. Capture those screenshots manually in Postman Desktop and avoid showing passwords or JWT values.
