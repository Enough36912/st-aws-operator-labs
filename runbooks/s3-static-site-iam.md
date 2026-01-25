# Runbook: S3 Static Website Hosting with IAM Access Controls

## Purpose
This runbook documents the deployment of a static website using Amazon S3 with controlled access and security-conscious configuration.

The objective is to deliver public content while minimizing unnecessary exposure.

## Architecture Overview
- S3 bucket configured for static website hosting
- Public read access limited to required objects
- IAM policies used to restrict administrative access
- Optional CloudFront integration (future enhancement)

## Prerequisites
- AWS CLI configured
- IAM permissions to create and manage S3 buckets and policies

## Deployment Steps

### 1. Create S3 Bucket
- Create a globally unique S3 bucket
- Disable public access blocking only as required for website hosting
- Enable static website hosting

### 2. Configure IAM Access
- Use IAM policies to restrict bucket administration
- Grant public read access only to website objects
- Avoid wildcard permissions where possible

### 3. Upload Website Content
- Upload static files (index.html, error.html)
- Validate correct content rendering via website endpoint

### 4. Verify Access Controls
- Confirm public users can access website content
- Confirm bucket listing and write access are restricted
- Validate IAM permissions for administrators

## Common Failure Modes
- Access denied due to public access block settings
- Incorrect bucket policy syntax
- Website endpoint misconfiguration
- Missing index or error documents

## Troubleshooting
- Review bucket policy and public access settings
- Validate S3 website configuration
- Test access using curl or browser

## Security Considerations
- Public access limited to required objects only
- Administrative access restricted via IAM
- No sensitive data stored in the bucket

## Validation Checklist
- [ ] Website accessible via S3 website endpoint
- [ ] Public access limited to read-only content
- [ ] Administrative actions restricted by IAM
- [ ] Configuration documented for repeatability

## Status
Validated in lab environment. Documented for repeatable deployment.
