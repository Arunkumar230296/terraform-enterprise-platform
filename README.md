# Terraform Enterprise Platform Documentation

## Overview

AWS infrastructure provisioned using reusable Terraform modules.

## Modules

| Module         | Purpose                                              |
| -------------- | ---------------------------------------------------- |
| VPC            | Creates VPC, subnets, Internet Gateway, route tables |
| Security Group | Creates EC2, RDS, EKS and ALB security rules         |
| EC2            | Creates compute instances                            |
| ECR            | Creates container image repository                   |
| RDS            | Creates MySQL database                               |
| EKS            | Creates Kubernetes cluster and node groups           |
| Monitoring     | Creates CloudWatch logs and alarms                   |

## Environments

- Dev
- Test
- Prod

## Terraform Commands

Initialize:

```bash
terraform init
```
