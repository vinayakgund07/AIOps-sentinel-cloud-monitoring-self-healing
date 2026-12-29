
# AWS IAM Module – AIOps Sentinel

## 1. Overview

The IAM (Identity and Access Management) module is responsible for managing secure access to AWS resources used by the AIOps Sentinel platform.

AWS IAM helps control who can access AWS services and what actions they are allowed to perform.

This module follows the principle of least privilege by granting only the permissions required for each AWS service.

## 2. AWS Resources

The IAM module will manage:

- IAM Roles
- IAM Policies
- IAM Role Policies
- IAM Instance Profiles
- Service Roles for AWS Lambda
- IAM Roles for EC2

## 3. Technologies Used

- Terraform
- AWS IAM
- AWS EC2
- AWS Lambda
- AWS CloudWatch
- HCL
- Git and GitHub

## 4. Module Responsibilities

- Create IAM roles for AWS services.
- Define reusable IAM policies.
- Attach required policies to IAM roles.
- Configure EC2 instance permissions.
- Configure Lambda execution permissions.
- Allow CloudWatch monitoring and logging.
- Provide secure service-to-service access.
- Follow least-privilege access principles.

## 5. IAM Architecture

```text
              AWS ACCOUNT
                   |
              IAM MODULE
                   |
          +--------+--------+
          |        |        |
        EC2      Lambda  CloudWatch
        Role      Role     Access
          |        |        |
          +--------+--------+
                   |
          IAM Policies
                   |
          Controlled AWS Access
```

## 6. Terraform Module Structure

```text
modules/
└── iam/
    ├── README.md
    ├── main.tf
    ├── variables.tf
    └── outputs.tf
```

### File Responsibilities

- main.tf – Defines IAM roles and policies.
- variables.tf – Defines configurable input variables.
- outputs.tf – Exposes IAM role and policy information.
- README.md – Documents the IAM module.

## 7. Expected Module Inputs

The module will support configurable inputs such as:

- project_name
- environment
- aws_region
- ec2_role_name
- lambda_role_name

## 8. Expected Module Outputs

The module will expose:

- ec2_role_arn
- ec2_instance_profile_name
- lambda_role_arn
- iam_policy_arn

## 9. Security Best Practices

- Follow the principle of least privilege.
- Avoid using AdministratorAccess for application roles.
- Do not hardcode AWS access keys or secret keys.
- Use IAM roles instead of storing credentials.
- Grant only the required service permissions.
- Review IAM policies regularly.
- Enable appropriate CloudTrail auditing.

## 10. Implementation Status

Documentation Created – IAM roles and policies will be implemented and validated during the AWS infrastructure development phase.

---

**Project:** AIOps Sentinel – AI-Powered Cloud Monitoring & Self-Healing Platform

**Author:** Vinayak Gund

**Cloud Platform:** Amazon Web Services (AWS)
