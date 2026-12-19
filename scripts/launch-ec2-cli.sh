#!/bin/bash
# Launch the lab with the AWS CLI. Requires AWS CLI v2 and configured credentials.
set -euo pipefail

REGION="${AWS_REGION:-us-east-1}"
KEY_NAME="lab-key"
SG_NAME="lab-web-sg"
INSTANCE_TYPE="t3.micro"

MY_IP="$(curl -s https://checkip.amazonaws.com)/32"
echo "Your IP: $MY_IP"

aws ec2 create-key-pair --region "$REGION" --key-name "$KEY_NAME" \
  --query 'KeyMaterial' --output text > "$KEY_NAME.pem"
chmod 400 "$KEY_NAME.pem"

VPC_ID=$(aws ec2 describe-vpcs --region "$REGION" --filters Name=isDefault,Values=true \
  --query 'Vpcs[0].VpcId' --output text)

SG_ID=$(aws ec2 create-security-group --region "$REGION" --group-name "$SG_NAME" \
  --description "Lab web server" --vpc-id "$VPC_ID" --query GroupId --output text)

aws ec2 authorize-security-group-ingress --region "$REGION" --group-id "$SG_ID" \
  --protocol tcp --port 22 --cidr "$MY_IP"
aws ec2 authorize-security-group-ingress --region "$REGION" --group-id "$SG_ID" \
  --protocol tcp --port 80 --cidr 0.0.0.0/0

AMI_ID=$(aws ssm get-parameter --region "$REGION" \
  --name /aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64 \
  --query 'Parameter.Value' --output text)

INSTANCE_ID=$(aws ec2 run-instances --region "$REGION" --image-id "$AMI_ID" \
  --instance-type "$INSTANCE_TYPE" --key-name "$KEY_NAME" --security-group-ids "$SG_ID" \
  --user-data file://scripts/setup-webserver.sh \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=web-server},{Key=Env,Value=lab}]' \
  --query 'Instances[0].InstanceId' --output text)

aws ec2 wait instance-running --region "$REGION" --instance-ids "$INSTANCE_ID"
IP=$(aws ec2 describe-instances --region "$REGION" --instance-ids "$INSTANCE_ID" \
  --query 'Reservations[0].Instances[0].PublicIpAddress' --output text)

printf 'REGION=%s\nINSTANCE_ID=%s\nSG_ID=%s\nKEY_NAME=%s\n' \
  "$REGION" "$INSTANCE_ID" "$SG_ID" "$KEY_NAME" > .lab-state
echo "Instance: $INSTANCE_ID"
echo "Site (give it ~1 min): http://$IP"
echo "SSH: ssh -i $KEY_NAME.pem ec2-user@$IP"
