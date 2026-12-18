The web application may read its own secret, and nothing else.

### Your tasks

1. Write a policy called `web-read` that can **read** `apps/web`, in the engine at `apps/`, which is version 2.

> A token with only this policy must not be able to read `apps/billing`.
