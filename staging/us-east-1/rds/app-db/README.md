# Staging application database

This stack creates a private, Single-AZ PostgreSQL instance in the support
cluster VPC. Inbound PostgreSQL traffic is limited to the EKS cluster security
group.

Apply `../../gke/support-cluster` and `../../secrets/app-db` first. This stack reads
their default local Terraform state files to obtain the VPC, private subnets,
cluster security group, and Secrets Manager ARN. If either stack uses a different
backend or state path, update the corresponding `terraform_remote_state` block.

The secret stack generates the master password and stores it in Secrets
Manager. The RDS stack reads the current secret version and Terraform also stores
the value in its state, so protect both local state files accordingly.
