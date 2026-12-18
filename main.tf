module "vpc" {
  source = "./modules/vpc"

  project_name = "aws-terraform-project"
}

module "security" {
  source = "./modules/security"

  project_name     = "aws-terraform-project"
  vpc_id           = module.vpc.vpc_id
  ssh_allowed_cidr = var.ssh_allowed_cidr
}

module "ec2" {
  source = "./modules/ec2"

  project_name      = "aws-terraform-project"
  subnet_id         = module.vpc.public_subnet_ids[0]
  security_group_id = module.security.security_group_id
  public_key_path   = var.public_key_path
  instance_type     = "t3.micro"
}
