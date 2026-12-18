## Your lab

| | |
| --- | --- |
| Terminal | A workstation container with `tofu`, OpenTofu's command |
| Your folder | `/workspace/site` |
| AWS | [Gopherstack](https://github.com/blackbirdworks/gopherstack), an AWS emulator, at `http://aws:8000` |

Gopherstack answers the same API calls as AWS, so OpenTofu uses the real `hashicorp/aws` provider. Nothing is created in a real AWS account, and you don't need one.

`/workspace/site/providers.tf` already points the provider at Gopherstack. `tofu init` downloads the provider the first time, so the lab needs the internet for that step.

Gopherstack keeps everything in memory. If the lab restarts, the buckets are gone.
