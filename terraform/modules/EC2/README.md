
# AWS EC2 Module – AIOps Sentinel

## 1. Overview

The EC2 (Elastic Compute Cloud) module is responsible for provisioning and managing virtual servers on AWS for the AIOps Sentinel platform.

Amazon EC2 provides scalable computing capacity to host applications, monitoring agents, and infrastructure components.

This module uses Terraform to automate EC2 instance provisioning and configuration.

## 2. AWS Resources

The EC2 module will manage the following resources:

- Amazon EC2 Instance
- EC2 Security Group (if managed by this module)
- EBS Root Volume
- IAM Instance Profile Attachment
- EC2 Key Pair (if required)

## 3. Technologies Used

- Terraform
- Amazon EC2
- Amazon EBS
- AWS IAM
- AWS VPC
- Amazon CloudWatch
- Linux
- HCL

## 4. Module Responsibilities

- Provision EC2 instances.
- Configure instance types and AMIs.
- Deploy instances inside the selected VPC subnet.
- Attach IAM instance profiles.
- Configure EBS storage.
- Configure security group associations.
- Enable monitoring and logging.
- Support application deployment and infrastructure monitoring.

## 5. EC2 Architecture

```text
                 AWS CLOUD
                     |
                AIOps Sentinel
                     |
                  AWS VPC
                     |
                Public Subnet
                     |
                 EC2 Instance
                     |
          +----------+----------+
          |          |          |
        Linux      IAM Role   EBS Volume
          |
     Application
          |
    CloudWatch Agent
          |
   Metrics and Logs
```

## 6. Terraform Module Structure

```text
modules/
└── ec2/
    ├── README.md
    ├── main.tf
    ├── variables.tf
    └── outputs.tf
```

### File Responsibilities

- main.tf – Defines EC2 instances and related resources.
- variables.tf – Defines configurable input variables.
- outputs.tf – Exposes EC2 instance information.
- README.md – Documents the EC2 module.

## 7. Expected Module Inputs

The module will support configurable inputs such as:

- project_name
- environment
- ami_id
- instance_type
- subnet_id
- security_group_ids
- iam_instance_profile
- root_volume_size
- key_name
- monitoring_enabled

## 8. Expected Module Outputs

The module will expose:

- instance_id
- instance_public_ip
- instance_private_ip
- instance_arn
- availability_zone

## 9. Security Best Practices

- Use IAM roles instead of hardcoded AWS credentials.
- Restrict SSH access to trusted IP addresses.
- Avoid exposing unnecessary ports.
- Use security groups to control network traffic.
- Use encrypted EBS volumes.
- Select appropriate instance types.
- Enable CloudWatch monitoring.
- Keep the operating system updated.
- Avoid exposing sensitive application data.

## 10. Implementation Status

Documentation Created – EC2 Terraform resources will be implemented and validated during the AWS infrastructure development phase.

---

**Project:** AIOps Sentinel – AI-Powered Cloud Monitoring & Self-Healing Platform

**Author:** Vinayak Gund

**Cloud Platform:** Amazon Web Services (AWS)
