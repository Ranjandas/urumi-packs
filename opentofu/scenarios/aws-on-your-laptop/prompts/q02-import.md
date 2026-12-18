Before OpenTofu, someone made a bucket called `team-logs` by hand, and it already holds logs. The team wants OpenTofu to manage it too.

### Your tasks

1. Manage the bucket as `aws_s3_bucket.logs`, in the `site` folder.
2. Apply, so the bucket is in the state.

> Don't delete the bucket or make it again: the logs in it must stay. When you're done, `tofu plan` must show no changes.
