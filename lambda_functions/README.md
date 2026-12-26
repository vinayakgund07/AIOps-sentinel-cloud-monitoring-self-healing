
# AWS Lambda – Automated Self-Healing Module

## 1. Overview
The Lambda module is responsible for processing infrastructure incidents and executing automated recovery operations in the AIOps Sentinel platform.

It integrates with Amazon EventBridge and CloudWatch to support event-driven incident management and controlled infrastructure recovery.

## 2. Key Components

- Incident Processor
- Self-Healing Handler
- Approval Handler
- Notification Handler

## 3. Technologies Used

- AWS Lambda
- Python
- Boto3
- Amazon EventBridge
- Amazon SNS
- AWS IAM

## 4. Responsibilities

- Process infrastructure monitoring alerts.
- Receive and handle incident events.
- Execute approved recovery operations.
- Restart unhealthy test services when authorized.
- Handle recovery failures and exceptions.
- Send recovery status to the notification module.

## 5. Recovery Workflow

1. Receive an infrastructure incident event.
2. Validate incident details.
3. Identify the recommended recovery action.
4. Check approval status for critical operations.
5. Execute the authorized recovery action.
6. Record recovery results.
7. Send notifications through Amazon SNS.

## 6. Security Considerations

- Follow IAM least-privilege principles.
- Validate all incoming events.
- Require approval for critical recovery operations.
- Never expose AWS credentials in source code.
- Maintain CloudWatch logs for Lambda execution.

## 7. Implementation Status

Planned – Lambda functions and automated recovery workflows will be implemented in upcoming development phases.
