# Postman Assets

Export your actual Postman collection to `HW06_Collection.json` after creating and validating it. Keep exported collection JSON in this folder.

1. Create a workspace and collection for HW06.
2. Configure a local environment using the template in `environments/local.template.json`.
3. Add `X-Student-Id: 23120184` to every request (a collection-level pre-request script is one option).
4. Add assertions for status codes, response schema/shape, and relevant business rules supported by the specification.
5. Export the collection and use Newman to execute it.

Do not commit a real token or password. The `.gitignore` excludes `environments/local.json`.
