#!/bin/bash
# Usage: bash backup.sh BUCKET-NAME  (copies the website logs to S3)
set -e
export PATH="$PATH:/snap/bin"
BUCKET="${1:?Give the S3 bucket name}"
FILE="site-$(date +%F-%H%M).log"
sudo docker logs site > "/tmp/$FILE" 2>&1
aws s3 cp "/tmp/$FILE" "s3://$BUCKET/logs/$FILE"
rm "/tmp/$FILE"
