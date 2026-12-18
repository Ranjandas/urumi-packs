## Your lab

Gopherstack, an AWS emulator, answers the same API calls as AWS, so OpenTofu uses the real `hashicorp/aws` provider. Nothing is created in a real AWS account, and you don't need one.

Your terminal opens in your lab folder. The `site` folder in it holds `providers.tf`, which sets up the provider, and the page to upload. The provider finds Gopherstack through the `AWS_ENDPOINT_URL` environment variable.

Choose a profile before you start:

| | docker | local |
| --- | --- | --- |
| Where it runs | Containers | Your computer, in Urumi's sandbox |
| You need | Docker | `tofu` and `gopherstack` installed outside your home folder |
| Lab folder | `/workspace` | A folder Urumi makes for this attempt |
| Gopherstack | `http://aws:8000` | `127.0.0.1`, on a port Urumi picks |

`tofu init` downloads the provider the first time, so the lab needs the internet for that step. In the local profile, the sandbox lets commands reach the internet for it, and nothing outside the lab folder.

Gopherstack keeps everything in memory. If the lab restarts, the buckets are gone.
