#!/bin/bash

# UPDATE THIS LINE WITH YOUR ACTUAL BUCKET NAME
S3_BUCKET="s3://my-jenkins-backup-bucket-unique-id"

TIMESTAMP=$(date +%Y-%m-%d-%H%M)
BACKUP_FILE="jenkins-backup-$TIMESTAMP.tar.gz"

echo "Step 1: Starting Jenkins data compression..."

# Archive Jenkins home
tar -czf "/tmp/$BACKUP_FILE" \
    --exclude='workspace' \
    --exclude='caches' \
    --exclude='*.log' \
    /var/lib/jenkins

echo "Step 2: Uploading $BACKUP_FILE to S3 bucket: $S3_BUCKET..."

# This will now use your real bucket
aws s3 cp "/tmp/$BACKUP_FILE" "$S3_BUCKET/backups/$BACKUP_FILE"

# Cleanup
rm "/tmp/$BACKUP_FILE"

echo "Backup process complete."
