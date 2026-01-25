#!/bin/bash

# Sync local static site content to S3 bucket
# Usage: ./s3-site-sync.sh <bucket-name>

BUCKET_NAME=$1

if [ -z "$BUCKET_NAME" ]; then
  echo "Usage: $0 <bucket-name>"
  exit 1
fi

aws s3 sync ./site s3://$BUCKET_NAME --delete
