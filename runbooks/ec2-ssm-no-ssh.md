# Runbook: EC2 Secure Management with Systems Manager (No SSH)

## Purpose
This runbook documents a secure pattern for managing Amazon EC2 instances using AWS Systems Manager Session Manager without opening inbound SSH access.

The goal is to reduce attack surface while maintaining full operational access.

## Architecture Overview
- EC2 instance with SSM Agent installed
- IAM role attached to EC2 with least-privilege SSM permissions
- No inbound SSH (port 22) allowed in security groups
- Management access via AWS Systems Manager Session Manager

## Prerequisites
- AWS CLI configured with sufficient permissions
- EC2 instance running Amazon Linux 2 or compatible AMI
- IAM permissions to create roles and attach policies

## Deployment Steps

### 1. Create IAM Role for EC2
- Create an IAM role for EC2
- Attach the managed policy: `AmazonSSMManagedInstanceCore`
- Ensure no additional permissions are granted beyond what is required

### 2. Launch EC2 Instance
- Launch EC2 instance using AWS CLI
- Attach the IAM role created above
- Place instance in a private subnet if possible
- Assign a security group with **no inbound SSH rules**

### 3. Verify SSM Connectivity
- Confirm the instance appears in Systems Manager → Managed Instances
- Validate SSM Agent is running on the instance

### 4. Connect Using Session Manager
- Use AWS Console or AWS CLI to start a session
- Verify shell access without any inbound ports exposed

## Common Failure Modes
- Instance does not appear in Managed Instances
- SSM Agent not installed or not running
- IAM role missing required permissions
- Instance has no outbound internet or VPC endpoints for SSM

## Troubleshooting
- Verify IAM role attachment
- Check SSM Agent status on the instance
- Confirm network connectivity to SSM endpoints
- Review Systems Manager logs for errors

## Security Considerations
- No inbound management ports exposed
- Access controlled via IAM and CloudTrail auditing
- Supports least-privilege and zero-trust patterns

## Validation Checklist
- [ ] No inbound SSH rule present
- [ ] Instance managed via Session Manager
- [ ] IAM role uses least-privilege policy
- [ ] Access attempts logged and auditable

## Status
Validated in lab environment. Documented for repeatable deployment.
