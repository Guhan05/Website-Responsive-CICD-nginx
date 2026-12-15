# Terraform Infrastructure

This directory contains Terraform configuration for an Ubuntu 24.04 EC2 deployment in AWS.

## Resources defined

- Ubuntu 24.04 LTS AMI lookup in the selected region.
- EC2 security group allowing public HTTP on port 80.
- SSH on port 22 restricted to the administrator's single IPv4 address (admin_cidr, /32).
- A t3.small EC2 instance with a 20 GiB gp3 root volume.
- EC2 user data to install and enable Docker.

## Configure

1. Copy terraform.tfvars.example to terraform.tfvars.
2. Set key_pair_name to an existing EC2 key pair in the selected region.
3. Set admin_cidr to your current public IPv4 address followed by /32.
4. Keep aws_region aligned with the region where you intend to create resources.

AWS credentials must be configured using an approved AWS profile or environment credentials. Do not commit credentials or terraform.tfvars.

## Validate without creating resources

Run from this directory:

    terraform fmt -check
    terraform init -backend=false
    terraform validate
    terraform plan

Review the plan before any apply operation.

## Important deployment note

Running terraform apply with this configuration creates a new EC2 instance and security group. The currently running project EC2 instance was created separately and is not imported into this Terraform state. Do not run terraform apply against the training AWS account unless a second instance is explicitly intended and its cost has been approved. The configuration is provided for review and validation without duplicating the live server.
