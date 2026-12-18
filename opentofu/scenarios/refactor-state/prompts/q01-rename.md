The team calls the web tier "frontend" now. Rename `terraform_data.web` to `terraform_data.frontend` in `/workspace/infra`.

### Your tasks

1. Rename the resource in the configuration, and update the output that uses it.
2. Make sure OpenTofu moves the existing resource instead of destroying it and creating a new one.
3. Apply, so the state uses the new name.

> The resource must keep its ID.
