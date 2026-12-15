variable "aws_region" {
  description = "AWS region in which the EC2 instance will be created."
  type        = string
  default     = "ap-southeast-2"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.small"
}

variable "key_pair_name" {
  description = "Name of an existing EC2 key pair in the selected region."
  type        = string
}

variable "admin_cidr" {
  description = "Administrator public IPv4 address in CIDR notation (for example, 203.0.113.10/32). SSH is not opened to the internet."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.admin_cidr)) && endswith(var.admin_cidr, "/32")
    error_message = "admin_cidr must be a single IPv4 address with /32."
  }
}
