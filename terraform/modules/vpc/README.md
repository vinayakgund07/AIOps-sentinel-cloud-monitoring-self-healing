
# AWS VPC Module – AIOps Sentinel

## 1. Overview

The VPC module is responsible for creating and managing the networking infrastructure required by the AIOps Sentinel platform using Terraform.

Amazon Virtual Private Cloud (VPC) provides an isolated and secure network environment for hosting AWS resources such as EC2 instances and other cloud services.

This module follows Infrastructure as Code (IaC) principles to provide reusable, scalable, and maintainable AWS networking infrastructure.

## 2. AWS Resources

The VPC module will manage the following AWS resources:

- Amazon VPC
- Public Subnet
- Internet Gateway (IGW)
- Public Route Table
- Route Table Association
- Security Group

## 3. Technologies Used

- Terraform
- AWS Provider
- Amazon VPC
- AWS Networking
- HCL
- Git and GitHub

## 4. Network Configuration

| Component | Configuration |
|---|---|
| VPC CIDR | 10.10.0.0/16 |
| Public Subnet CIDR | 10.10.1.0/24 |
| AWS Region | ap-south-1 |
| Internet Gateway | Enabled |
| Public IP Assignment | Enabled |
| NAT Gateway | Not configured |
| Security Group | Configurable |

## 5. Module Responsibilities

- Create an isolated AWS VPC.
- Configure public subnet networking.
- Attach an Internet Gateway to the VPC.
- Configure public route tables.
- Enable internet routing for public resources.
- Associate subnets with route tables.
- Configure security groups for network access control.
- Support secure communication between AWS resources.

## 6. Network Architecture

```text
             AWS CLOUD
                 |
          AIOps Sentinel VPC
           10.10.0.0/16
                 |
          Public Subnet
           10.10.1.0/24
                 |
          Internet Gateway
                 |
          Public Route Table
                 |
          Security Group
                 |
          AWS Resources
```

## 7. Terraform Module Structure

```text
modules/
└── vpc/
    ├── README.md
    ├── main.tf
    ├── variables.tf
    └── outputs.tf
```

### File Responsibilities

- main.tf – Defines VPC and networking resources.
- variables.tf – Defines configurable input variables.
- outputs.tf – Exposes VPC and networking resource IDs.
- README.md – Documents the VPC module.

## 8. Expected Module Inputs

The module will support configurable inputs such as:

- project_name
- vpc_cidr
- public_subnet_cidr
- availability_zone
- environment

## 9. Expected Module Outputs

The module will expose:

- vpc_id
- public_subnet_id
- internet_gateway_id
- public_route_table_id
- security_group_id

## 10. Security Best Practices

- Follow AWS networking security best practices.
- Restrict inbound traffic to authorized sources.
- Avoid exposing unnecessary ports.
- Follow the principle of least privilege.
- Use security groups to control network traffic.
- Avoid unnecessary NAT Gateway costs.
- Review network configurations before deployment.

## 11. Implementation Status

Documentation Created – The VPC module's reusable Terraform configuration will be implemented and validated during the AWS infrastructure development phase.

---

**Project:** AIOps Sentinel – AI-Powered Cloud Monitoring & Self-Healing Platform

**Author:** Vinayak Gund

**Cloud Platform:** Amazon Web Services (AWS)
