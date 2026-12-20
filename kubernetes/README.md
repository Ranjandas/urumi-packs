# Kubernetes Labs

Deploy an app to a real Kubernetes cluster, repair a broken one, pass it settings and limit access.


| Scenario | Difficulty | Time | What you do |
| --- | --- | --- | --- |
| Kubernetes Operations | intermediate | 40m | Run an app on a real Kubernetes cluster: deploy it, repair a broken one, pass it settings and limit who can do what. |

The scenario has two profiles. Choose one when you start it:

| Profile | What runs | What you need |
| --- | --- | --- |
| `docker` (default) | A one-node k3s cluster and a workstation, in Docker containers. The k3s container is privileged, like every Kubernetes-in-Docker tool. | Docker |
| `minikube` | A minikube virtual machine of its own for each attempt, which is both the workstation and the cluster's only node. | minikube, a virtual machine tool and the [minikube plugin](https://urumi.dev/get-started/install/#add-the-minikube-plugin) |

Images are pinned by digest. No lab needs an account.

Add this pack with `urumi pack add https://github.com/Ranjandas/urumi-packs.git --subpath kubernetes`, or find it in the Catalog tab.
