variable "aws_region" {
  description = "AWS region where infrastructure will be deployed"
  type        = string
  default     = "ap-south-1"
}

variable "ssh_allowed_cidr" {
  description = "Your public IP allowed to SSH into project instances"
  type        = string
}

variable "public_key_path" {
  description = "Local path to the SSH public key"
  type        = string
  default     = "~/.ssh/aws-terraform-project.pub"
}
