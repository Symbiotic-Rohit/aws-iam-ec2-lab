#!/bin/bash
# Deletes resources created by launch-ec2-cli.sh (reads .lab-state).
set -euo pipefail
source .lab-state
aws ec2 terminate-instances --region "$REGION" --instance-ids "$INSTANCE_ID" >/dev/null
aws ec2 wait instance-terminated --region "$REGION" --instance-ids "$INSTANCE_ID"
aws ec2 delete-security-group --region "$REGION" --group-id "$SG_ID"
aws ec2 delete-key-pair --region "$REGION" --key-name "$KEY_NAME"
rm -f "$KEY_NAME.pem" .lab-state
echo "Cleanup complete."
