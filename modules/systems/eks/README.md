# EKS system module

Creates a VPC with public and private subnets, one NAT gateway, an EKS control
plane, and an EKS managed node group. Workers run in private subnets; public
subnets are tagged for internet-facing Kubernetes load balancers.

Configure the AWS provider and credentials in the calling Terraform root. The
AWS account must have permission to create EKS, EC2, and IAM resources. NAT
gateway and EKS resources incur AWS charges.

```hcl
module "eks" {
  source = "../../modules/systems/eks"

  name                 = "dev-eks"
  availability_zones   = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs  = ["10.0.0.0/24", "10.0.1.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.11.0/24"]
}
```

The public Kubernetes API endpoint is enabled by default and permits all IPv4
addresses by default. Restrict `endpoint_public_access_cidrs` to trusted ranges,
or set `endpoint_public_access = false` to make the endpoint private only. Set
`kubernetes_version` to pin the EKS control plane version.

The default configuration creates one managed node group named
`<name>-workers`. Set `node_groups` to configure multiple groups:

```hcl
node_groups = {
  general = {
    instance_types = ["t3.medium"]
    capacity_type  = "ON_DEMAND"
    desired_size   = 2
    min_size       = 1
    max_size       = 4
  }
  spot = {
    instance_types = ["t3.large"]
    capacity_type  = "SPOT"
    desired_size   = 0
    min_size       = 0
    max_size       = 5
  }
}
```

Node group names are `<name>-<map key>` and are exposed in `node_group_names`.
