Your team wants its site in S3. In this lab, S3 is Gopherstack, an emulator, but OpenTofu doesn't know the difference.

The `site` folder, in the folder your terminal opens in, already holds `providers.tf`. Add your configuration next to it, in `site/main.tf`.

| Block | Name | What it holds |
| --- | --- | --- |
| `resource` | `aws_s3_bucket.site` | A bucket called `team-site` |
| `resource` | `aws_s3_bucket_versioning.site` | Versioning turned on for that bucket |
| `resource` | `aws_s3_object.index` | `site/index.html`, stored as `index.html` |
| `output` | `bucket_name` | The bucket's name |

### Your tasks

1. Write the configuration.
2. Initialise the `site` folder and apply it.

> `tofu init` downloads the AWS provider the first time. It can take a minute.
