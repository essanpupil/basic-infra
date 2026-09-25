# basic-infra

Proof of Concept for AWS infrastructure managed with Terraform.

## Folder layout

```text
.
├── central
│   └── global/iam-users
├── dev
│   ├── global/iam-roles
│   └── us-east-1
│       ├── gke
│       │   ├── argo-cd
│       │   └── support-cluster
│       ├── rds/app-db
│       ├── secrets/app-db
│       └── vpc
├── staging
│   ├── global/iam-roles
│   └── us-east-1
│       ├── gke
│       │   ├── argo-cd
│       │   └── support-cluster
│       ├── rds/app-db
│       ├── secrets/app-db
│       └── vpc
└── prod
    ├── global/iam-roles
    └── us-east-1
        ├── gke
        │   ├── argo-cd
        │   └── support-cluster
        ├── rds/app-db
        ├── secrets/app-db
        └── vpc
```

The `dev`, `staging`, and `prod` directories represent workload environments.
The central account is outside those environments and owns the shared IAM users.
`global` is for resources that are not region-specific; `us-east-1` contains
regional resources.

Direct Terraform module calls use the Git repository at
`https://github.com/essanpupil/basic-infra.git`, pinned to `main`.

The central IAM user configuration uses the AWS CLI profile named `central` and
requires `dev_account_id`, `staging_account_id`, and `prod_account_id` to grant
each user permission to assume their assigned engineering role in all three
accounts. Each environment's IAM role configurations require `central_account_id`
so their trust policies can refer to users in the central account.

The dev configurations use the default AWS CLI profile. Staging and production
use the `staging` and `prod` profiles. Configure those profiles with credentials
for their respective AWS accounts before applying. The Argo CD and RDS stacks
read local Terraform state from their environment's support-cluster and secrets
stacks; apply those dependencies first.
