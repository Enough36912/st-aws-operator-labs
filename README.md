# AWS Cloud Operator Labs

This repository documents hands-on AWS cloud operations work focused on deployment, troubleshooting, security, and repeatability.

The goal is not demos—it’s operator-grade workflows that actually hold up under failure.

## What This Proves
- Ability to deploy and manage AWS infrastructure using the AWS CLI
- Comfort troubleshooting broken configurations until they work
- Security-first thinking (least privilege, MFA, no-inbound-access patterns)
- Documentation as a system, not an afterthought

## Labs (in progress)
- [x] EC2 secure management using Systems Manager (no inbound SSH)
- [x] S3 static website hosting with IAM access controls


## Runbook Philosophy
Every lab produces:
- a repeatable deployment process
- common failure modes
- documented fixes
- security considerations

If it can’t be repeated, it doesn’t count.

## Tooling
- AWS CLI
- EC2, IAM, S3, Systems Manager
- Markdown runbooks

## Status
Active build. Labs and runbooks are added incrementally as they are validated.
