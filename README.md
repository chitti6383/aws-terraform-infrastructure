# AWS Infrastructure Provisioning with Terraform

A hands-on Infrastructure as Code project using Terraform to provision AWS infrastructure.

## Project Overview

Region: AWS Mumbai (ap-south-1)

Infrastructure:
- Custom VPC (10.0.0.0/16)
- Two public subnets across two Availability Zones
- Two private subnets across two Availability Zones
- Internet Gateway
- Public and private route tables
- Security Group
- Ubuntu 24.04 EC2 instance
- Encrypted gp3 storage
- Nginx web server

## Architecture

See [Architecture Diagram](docs/architecture.md).

## Terraform Concepts

- Infrastructure as Code
- Reusable Terraform modules
- Variables and outputs
- Data sources
- Resource dependencies
- Terraform state management

## AWS Services

- Amazon VPC
- Amazon EC2
- Amazon EBS
- Security Groups
- Internet Gateway

## Deployment

Prerequisites:
- AWS CLI
- Terraform
- Git
- AWS credentials configured locally

Initialize:

    terraform init

Format:

    terraform fmt -recursive

Validate:

    terraform validate

Review:

    terraform plan

Deploy:

    terraform apply

## Verification

Check outputs:

    terraform output

Test web server:

    curl http://$(terraform output -raw ec2_public_ip)

Expected response:

    AWS Terraform Project - Web Server Running!

## Security

- SSH restricted to administrator IP.
- HTTP allowed on port 80.
- IMDSv2 required.
- Encrypted EBS root volume.
- Private SSH keys excluded from Git.

## Cleanup

Remove AWS resources when finished:

    terraform destroy

Review the plan before confirming.

## Project Status

Successfully deployed and tested:
- VPC and subnet provisioning
- Security group configuration
- EC2 deployment
- SSH connectivity
- Nginx web server
- HTTP 200 OK response
