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

## GitHub Actions Terraform plans and applies

Each AWS account has a plan workflow (`Terraform plan central`, `dev`,
`staging`, and `production`) and a separate manually triggered apply workflow.
Pushes to `main` plan the affected account's stacks in dependency order. Manual
plan runs in workload accounts can select `foundation` or `dependents` while
bootstrapping; `all` is the normal steady-state choice. Plan runs print readable
Terraform output for review and save both that output and
the exact binary plan to the account's S3 plan bucket. To apply, open the
matching `Apply ... Terraform plan` workflow, enter the successful plan
workflow's run ID, and approve the GitHub Environment if it is protected. The
apply workflow downloads those saved plans and checks out the exact commit that
produced them; it does not create a new plan. A plan can fail to apply if its
state has changed since it was created, in which case generate and review a new
plan. Human-readable output is stored at
`s3://<TF_PLAN_BUCKET>/<environment>/runs/<plan-run-id>/<stack-path>.txt`; the
matching `.tfplan` object is the binary file used by the apply workflow.

Before enabling the workflows:

1. In each AWS account, create a private state bucket and a separate private
   plan bucket. Enable encryption, block public access, and configure lifecycle
   expiration for old plan files. Set bucket versioning on the state bucket.
   Each root uses a separate S3 state key and S3 lock file.
2. Configure GitHub OIDC (`token.actions.githubusercontent.com`) in each AWS
   account. Create a deployment role for that account. Its trust policy must
   allow this repository with both matching GitHub environment subjects, for
   example `repo:essanpupil/basic-infra:environment:dev-plan` and
   `repo:essanpupil/basic-infra:environment:dev-apply`. The role needs access to
   that account's state bucket, plan bucket, and the AWS resources managed by
   its Terraform stacks. The central role also needs permission to manage
   shared IAM users and policies.
3. Create GitHub Environments named `central-plan`, `dev-plan`, `staging-plan`,
   `prod-plan` and `central-apply`, `dev-apply`, `staging-apply`, `prod-apply`.
   Configure these variables on each environment. Duplicate them across the
   matching `*-plan` and `*-apply` environments:

   | Environment account | Required variables |
   | --- | --- |
   | All four | `AWS_ROLE_ARN`, `AWS_ACCOUNT_ID`, `TF_STATE_BUCKET`, `TF_PLAN_BUCKET` |
   | `central` | `DEV_AWS_ACCOUNT_ID`, `STAGING_AWS_ACCOUNT_ID`, `PROD_AWS_ACCOUNT_ID` |
   | `dev`, `staging`, `prod` | `CENTRAL_AWS_ACCOUNT_ID` |

   Account IDs are 12 digit AWS account IDs. Add required reviewers to
   `prod-apply` to gate production changes after plan review. Restrict both
   plan and apply environments to the `main` branch so manual dispatch cannot
   obtain deployment credentials from another branch.
4. Move existing local Terraform states to their matching S3 backends before
   planning. In each Terraform root, with matching AWS credentials, run
   `terraform init -migrate-state` with the same bucket, region `us-east-1`,
   encryption, lock-file, and key settings used by the workflows. A key is
   `<environment>/<stack-path>.tfstate`, for example
   `dev/us-east-1/vpc.tfstate`. Back up local state securely first.

The plan and apply workflows use OIDC credentials, verify the AWS account, and
isolate state keys by account and stack. Plan files contain sensitive
configuration and state data: restrict S3 read/write access to the deployment
role, use encryption, and expire plans after the review window. State-backed
dependencies must already have state before a consumer stack can plan. For a
new environment, run its plan workflow with `stack_set: foundation`, review and
apply that plan, then run it with `stack_set: dependents` to plan RDS and Argo
CD after the support-cluster and secret states exist. Those stacks read the
dependency outputs from remote state.

Central IAM configuration requires the three workload account IDs so users can
assume their assigned engineering roles. Each environment's IAM roles require
`central_account_id` to trust users from the central account. For local runs,
authenticate to the target account using the AWS CLI or environment credentials;
the Terraform provider does not select a named AWS profile.
