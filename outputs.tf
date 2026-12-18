output "vpc_id" {
  description = "ID of the project VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

output "availability_zones" {
  description = "Availability Zones used"
  value       = module.vpc.availability_zones
}

output "security_group_id" {
  description = "ID of the web security group"
  value       = module.security.security_group_id
}

output "ec2_instance_id" {
  description = "Web server EC2 instance ID"
  value       = module.ec2.instance_id
}

output "ec2_public_ip" {
  description = "Web server public IP"
  value       = module.ec2.public_ip
}

output "ec2_public_dns" {
  description = "Web server public DNS"
  value       = module.ec2.public_dns
}
