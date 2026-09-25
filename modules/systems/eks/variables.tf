variable "name" {
  description = "Name for the EKS cluster and its supporting resources."
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "At least two AWS availability zones for the cluster."
  type        = list(string)

  validation {
    condition     = length(var.availability_zones) >= 2
    error_message = "EKS requires private subnets in at least two availability zones."
  }
}

variable "public_subnet_cidrs" {
  description = "One public subnet CIDR per availability zone."
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "One private subnet CIDR per availability zone."
  type        = list(string)
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version; omit to use the AWS default."
  type        = string
  default     = null
}

variable "endpoint_public_access" {
  description = "Allow public access to the Kubernetes API endpoint."
  type        = bool
  default     = true
}

variable "endpoint_public_access_cidrs" {
  description = "CIDR blocks allowed to reach the public Kubernetes API endpoint."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "enabled_cluster_log_types" {
  description = "EKS control plane log types to publish to CloudWatch."
  type        = list(string)
  default     = ["api", "audit", "authenticator", "controllerManager", "scheduler"]
}

variable "instance_types" {
  description = "EC2 instance types for managed worker nodes."
  type        = list(string)
  default     = ["t3.medium"]
}

variable "capacity_type" {
  description = "Worker capacity type: ON_DEMAND or SPOT."
  type        = string
  default     = "ON_DEMAND"
}

variable "desired_size" {
  description = "Desired worker node count."
  type        = number
  default     = 2
}

variable "min_size" {
  description = "Minimum worker node count."
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum worker node count."
  type        = number
  default     = 3
}

variable "node_groups" {
  description = "Optional managed node groups keyed by a short name; when null, the legacy single-group settings are used."
  type = map(object({
    instance_types = list(string)
    ami_type       = optional(string)
    capacity_type  = string
    desired_size   = number
    min_size       = number
    max_size       = number
  }))
  default = null
}

variable "tags" {
  description = "Tags applied to the system resources."
  type        = map(string)
  default     = {}
}
