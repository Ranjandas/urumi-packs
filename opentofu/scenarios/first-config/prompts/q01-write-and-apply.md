Write your first configuration in `/workspace/app`.

| Block | Name | What it holds |
| --- | --- | --- |
| `variable` | `environment` | A string, `dev` unless set otherwise |
| `resource` | `terraform_data.app` | The input `app-` followed by the environment, such as `app-dev` |
| `output` | `app_name` | The resource's output |

### Your tasks

1. Write the configuration in `/workspace/app/main.tf`.
2. Initialise the folder, and apply the configuration in the `default` workspace, without setting `environment`.

> `tofu output app_name` in `/workspace/app` must print `app-dev`.
