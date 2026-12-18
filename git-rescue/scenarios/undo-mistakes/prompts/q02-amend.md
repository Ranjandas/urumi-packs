On the branch `feature/config`, which was never pushed, the commit "Add config" also added `secrets.env`, which must never be committed.

### Your tasks

1. Change the branch so that no commit on it contains `secrets.env`, but "Add config" still adds `config.yaml`.
2. Keep `secrets.env` in `/workspace/shop` as an untracked file.
3. Commit a `.gitignore` on the branch, with the line `secrets.env`.
