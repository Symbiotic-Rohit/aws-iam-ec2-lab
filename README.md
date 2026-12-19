# AWS IAM + EC2 Web Server Lab

Beginner lab covering IAM, least privilege, launching EC2, security groups, and deploying a static site with Apache.

## Objectives
1. Learn IAM users, groups, roles, policies, and permissions
2. Understand basic AWS security and the principle of least privilege
3. Launch and configure an Amazon EC2 instance
4. Configure a Security Group and connect to EC2
5. Install a web server and deploy a basic HTML website

## Repo layout
```
website/index.html                          Sample site
scripts/setup-webserver.sh                  Installs and starts Apache
scripts/deploy.sh                           Copies index.html to the instance
iam-policies/s3-read-only.json              Example read-only policy
iam-policies/ec2-start-stop-least-privilege.json   Tag-scoped least-privilege policy
iam-policies/ec2-trust-policy.json          Trust policy so EC2 can assume a role
```

## 1. IAM
- **User**: identity for a person/app. **Group**: users sharing permissions. **Role**: temporary, assumable identity. **Policy**: JSON permissions document.
- Console: IAM → User groups → create `Developers` → attach policy → Users → create user → add to group.
- Log in as that user and confirm actions outside the policy are denied.

## 2. Least privilege
- Grant only what's needed; deny is the default and explicit Deny wins.
- No root for daily work; enable MFA on root.
- Prefer roles over long-lived access keys; manage permissions via groups.

## 3. Launch EC2
- AMI: Amazon Linux 2023 | Type: t2.micro / t3.micro | Create and save a key pair (`.pem`).

## 4. Security Group and SSH
| Type | Port | Source |
|------|------|--------|
| SSH  | 22   | My IP  |
| HTTP | 80   | 0.0.0.0/0 |

```bash
chmod 400 mykey.pem
ssh -i mykey.pem ec2-user@<public-ip>
```

## 5. Deploy the site
On the instance:
```bash
sudo bash setup-webserver.sh
```
Or from your machine:
```bash
./scripts/deploy.sh mykey.pem <public-ip>
```
Open `http://<public-ip>`.

## Troubleshooting
- Page won't load: port 80 open? Using `http://` not `https://`?
- SSH key rejected: `chmod 400 key.pem`.
- SSH timeout: your IP changed; update the SSH rule.

## Clean up
Terminate the instance when done to avoid charges.
