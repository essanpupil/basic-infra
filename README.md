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
