# 3. Launch an EC2 instance

1. EC2 → **Launch instance**.
2. Name: `web-server`.
3. AMI: **Amazon Linux 2023** (free tier eligible).
4. Instance type: `t2.micro` or `t3.micro`.
5. Key pair: **Create new key pair** (RSA, `.pem`). Download it. It can't be downloaded again.
6. Network settings: create or choose a security group (next guide).
7. Storage: default 8 GiB gp3.
8. **Launch instance**, then wait for *2/2 checks passed*.
