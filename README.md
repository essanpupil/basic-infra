# basic-infra
Proof of Concept for basic GKE infra code repo.

## Task A: Terraform
### Folder layout
```
.
├── dev
│   ├── global
│   └── us-east-1
│       ├── gke
│       └── vpc
├── central
│   └── global
│       └── iam-users
├── staging
│   ├── global
│   └── us-east-1
│       └── gke
└── prod
    ├── global
    └── us-east-1
        └── gke
```
### Descriptions
1. Folder dev, staging, and prod each represent deployment environment.
2. Subfolder us-east-1 represent region where the resources is deployed.
3. Subfodler global is used to configure resources that is not region sensitive such as IAM, S3, etc.
4. The central account is kept outside the workload environments and owns shared IAM users.

The central IAM user configuration uses the AWS CLI profile named `central` and
requires `dev_account_id` to grant each user permission to assume their assigned
dev role. The dev IAM role configurations require `central_account_id` so their
trust policies can refer to the users in that account.
