variable "cluster_name" {
  description = "Name of the EKS cluster for this node group."
  type        = string
}

variable "node_group_name" {
  description = "EKS managed node group name."
  type        = string
}

variable "node_role_arn" {
  description = "IAM role ARN assumed by worker nodes."
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs in which to launch worker nodes."
  type        = list(string)
}

variable "instance_types" {
  description = "EC2 instance types for worker nodes."
  type        = list(string)
}

variable "ami_type" {
  description = "Optional EKS-optimized AMI type for the worker nodes."
  type        = string
  default     = null
}

variable "capacity_type" {
  description = "Worker capacity type: ON_DEMAND or SPOT."
  type        = string
}

variable "desired_size" {
  description = "Desired worker node count."
  type        = number
}

variable "min_size" {
  description = "Minimum worker node count."
  type        = number
}

variable "max_size" {
  description = "Maximum worker node count."
  type        = number
}

variable "tags" {
  description = "Tags applied to the managed node group."
  type        = map(string)
  default     = {}
}
