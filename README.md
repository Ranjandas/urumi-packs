# Urumi Packs

Hands-on labs for [Urumi](https://github.com/Ranjandas/urumi), the local-first runner for labs and challenges. Every lab runs in Docker containers on your computer, and checks your work as you go.

| Pack | What's in it |
| --- | --- |
| [Ops Bootcamp](ops-bootcamp/) | Five short labs, from files and processes to Git, secrets and infrastructure as code. A collection opens each one when you pass the one before it. |
| [OpenBao Labs](openbao/) | Store secrets, write policies and tokens, and bring a sealed OpenBao server online. |
| [OpenTofu Labs](opentofu/) | Write your first OpenTofu configuration, then refactor it without replacing anything. |
| [Git Rescue](git-rescue/) | Get lost work back and undo mistakes without breaking anyone else's history. |
| [Linux Labs](linux/) | Look after a small web server: permissions, a broken website, logs and a scheduled backup. |
| [Kubernetes Labs](kubernetes/) | Deploy an app to a real cluster, repair a broken one, pass it settings and limit access. It runs in Docker, or in a minikube virtual machine. |

## Use them

Subscribe to the catalog in the app's **Catalog** tab, or from the command line:

```sh
urumi catalog add https://packs.urumi.dev/catalog.json
```

Or add one pack straight from Git:

```sh
urumi pack add https://github.com/Ranjandas/urumi-packs.git --subpath ops-bootcamp
```

You need Urumi 0.1.0 or later, and Docker. The images are pinned by digest, and the labs need no account and no cloud. The Kubernetes lab can also run in a minikube virtual machine instead of Docker.

## How this repository works

Each folder is a pack, with a `urumi.yaml` of `kind: Pack`. Its scenarios are in `scenarios/`, and its collections, if it has any, in `collections/`. CI validates every pack, runs `urumi pack test` on every scenario, and publishes the catalog that `urumi catalog build` makes to GitHub Pages.

To work on a scenario:

```sh
urumi pack validate ops-bootcamp
urumi pack test ops-bootcamp --scenario shell-files --trust
```

`pack test` builds the lab, checks that an untouched lab fails, runs `solutions/solve-all.sh`, checks that every lab question then passes, and removes the lab. Read a scenario's scripts before you run them with `--trust`.

See [Write your first pack](https://urumi.dev/write-packs/first-pack/) and [Build a collection](https://urumi.dev/write-packs/collections/).

## Licence

Apache-2.0. See [LICENSE](LICENSE).
