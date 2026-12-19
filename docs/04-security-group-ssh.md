# 4. Security group and SSH

A security group is a stateful virtual firewall attached to the instance.

| Type | Protocol | Port | Source |
|------|----------|------|--------|
| SSH  | TCP | 22 | My IP |
| HTTP | TCP | 80 | 0.0.0.0/0 |

## Connect
```bash
chmod 400 lab-key.pem
ssh -i lab-key.pem ec2-user@<public-ip>
```
Windows: use PowerShell `ssh`, PuTTY (convert with PuTTYgen), or **EC2 Instance Connect** in the console.

## Troubleshooting
- `Permission denied (publickey)`: wrong key or user (Amazon Linux uses `ec2-user`).
- `UNPROTECTED PRIVATE KEY FILE`: run `chmod 400`.
- Timeout: your public IP changed; update the SSH rule.
