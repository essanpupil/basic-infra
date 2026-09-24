variable "name" {
  description = "EKS cluster and worker resource name prefix."
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs for cluster networking and worker nodes."
  type        = list(string)
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version; omit to use the AWS default."
  type        = string
  default     = null
}

variable "endpoint_public_access" {
  description = "Allow public access to the EKS Kubernetes API endpoint."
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

variable "tags" {
  description = "Tags applied to EKS resources."
  type        = map(string)
  default     = {}
}
