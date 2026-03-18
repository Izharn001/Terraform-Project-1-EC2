# Terraform Project 1 - EC2 Starter Lab

## Overview
This project provisions an AWS EC2 instance using Terraform, including a security group for SSH access. It demonstrates core Infrastructure as Code (IaC) concepts such as variables, outputs, and resource dependencies.

## Resources Created
- AWS EC2 instance
- AWS Security Group allowing SSH access

## Skills Practiced
- Provider configuration
- Variables and outputs
- Resource creation and dependency management
- Terraform workflow: init, plan, apply, destroy

## How to run
- terraform init
- terraform validate
- terraform plan
- terraform apply

To destroy resources:
- terraform destroy

## Challenges & Fixes

### Issue: Terraform validation error after renaming resource
- I changed the EC2 resource name from "web" to "myEC2"
- Did not update references in outputs.tf

### Fix:
- Updated output references to match new resource name:
  aws_instance.myEC2.public_ip

### Lesson Learned:
- Terraform references must match exactly
- Renaming resources requires updating all dependent references

## Improvements
- Replace static AMI with dynamic lookup using data source
- Add key pair for SSH access
- Create custom VPC instead of default