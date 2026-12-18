# OpenBao Labs

Store secrets, write policies and tokens, and bring a sealed OpenBao server online.


| Scenario | Difficulty | Time | What you do |
| --- | --- | --- | --- |
| Store Secrets in KV | foundational | 20m | Enable a versioned key/value engine, store an application's credentials, and rotate a password without losing the old one. |
| Policies and Tokens | intermediate | 25m | Write a least-privilege policy, hand out a short-lived token, and let a person log in with a username and password. |
| Initialise and Unseal | intermediate | 20m | Bring a brand-new OpenBao server online: initialise it with split unseal keys, unseal it, and use the root token once. |

## Collection: OpenBao from Scratch

Secrets first, then who may read them, then running the server yourself. Take the steps in any order; the collection keeps your progress.

Every lab runs in Docker containers on your computer, with images pinned by digest. No lab needs an account, and unless a lab says otherwise, none needs the internet once the images are downloaded.

Add this pack with `urumi pack add https://github.com/Ranjandas/urumi-packs.git --subpath openbao`, or find it in the Catalog tab.
