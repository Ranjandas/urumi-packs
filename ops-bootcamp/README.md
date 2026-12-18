# Ops Bootcamp

Five short labs, from files and processes to Git, secrets and infrastructure as code. Each one opens when you pass the one before it.


| Scenario | Difficulty | Time | What you do |
| --- | --- | --- | --- |
| Files and Permissions | foundational | 15m | Make a script run, keep a config file private, and find the one log file that holds an error. |
| Processes and Logs | foundational | 20m | Stop a runaway process that fills a log, and answer two questions from a web server's access log. |
| Git First Aid | foundational | 15m | Get back a file you deleted by accident, and undo a bad commit without losing its history. |
| Secrets with OpenBao | foundational | 15m | Read a secret your application needs from OpenBao, and store a new one, instead of keeping them in files. |
| Infrastructure as Code | foundational | 15m | Apply an OpenTofu configuration someone else wrote, then change it and apply the change. |

## Collection: Ops Bootcamp

From your first shell to your first OpenTofu apply. Each step opens when you pass the one before it.

Every lab runs in Docker containers on your computer, with images pinned by digest. No lab needs an account, and unless a lab says otherwise, none needs the internet once the images are downloaded.

Add this pack with `urumi pack add https://github.com/Ranjandas/urumi-packs.git --subpath ops-bootcamp`, or find it in the Catalog tab.
