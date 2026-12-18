# OpenTofu Labs

Write your first OpenTofu configuration, refactor it without replacing anything, and build AWS resources against a local emulator.

AWS on Your Laptop uses the real AWS provider against [Gopherstack](https://github.com/blackbirdworks/gopherstack), an MIT-licensed AWS emulator that runs in the lab. It needs no AWS account, but `tofu init` downloads the provider, so that step needs the internet.

| Scenario | Difficulty | Time | What you do |
| --- | --- | --- | --- |
| Your First Configuration | foundational | 20m | Write a configuration with a variable, a resource and an output, apply it, and keep a second copy in its own workspace. |
| Refactor Without Replacing | intermediate | 25m | Rename a resource and stop managing another, so the plan stays empty and nothing is destroyed or created again. |
| AWS on Your Laptop | intermediate | 30m | Use the real AWS provider against an emulator: create a versioned S3 bucket with a page in it, then bring a bucket someone made by hand under OpenTofu. |

Every lab runs in Docker containers on your computer, with images pinned by digest. No lab needs an account, and unless a lab says otherwise, none needs the internet once the images are downloaded.

Add this pack with `urumi pack add https://github.com/Ranjandas/urumi-packs.git --subpath opentofu`, or find it in the Catalog tab.
