# AWS IAM + EC2 Web Server Lab

![AWS](https://img.shields.io/badge/AWS-EC2%20%7C%20IAM-orange)
![License](https://img.shields.io/badge/license-MIT-blue)
![CI](https://github.com/Symbiotic-Rohit/aws-iam-ec2-lab/actions/workflows/ci.yml/badge.svg)

A hands-on beginner project that covers AWS identity and access management, basic cloud security, and deploying a website on an Amazon EC2 instance.

## Objectives

1. Learn IAM users, groups, roles, policies, and permissions
2. Understand basic AWS security and the principle of least privilege
3. Launch and configure an Amazon EC2 instance
4. Configure a Security Group and connect to EC2
5. Install a web server and deploy a basic HTML website

## Architecture

```mermaid
flowchart LR
    Admin[IAM User in Developers group] -->|Console / CLI| AWS[(AWS Account)]
    Visitor[Browser] -->|HTTP :80| SG{Security Group}
    You[Your IP] -->|SSH :22| SG
    SG --> EC2[EC2 t2.micro<br/>Amazon Linux 2023<br/>Apache httpd]
    EC2 -.assumes.-> Role[IAM Role<br/>least privilege]
```

## Repo layout

```
.
├── docs/                      Step-by-step guides
│   ├── 01-iam.md
│   ├── 02-least-privilege.md
│   ├── 03-launch-ec2.md
│   ├── 04-security-group-ssh.md
│   ├── 05-deploy-website.md
│   └── cleanup.md
├── iam-policies/              Example IAM policy documents
├── scripts/
│   ├── setup-webserver.sh     Install and start Apache (run on EC2 / User data)
│   ├── deploy.sh              Push website/ to the instance over SSH
│   ├── launch-ec2-cli.sh      Launch everything with the AWS CLI
│   └── cleanup-cli.sh         Delete what the CLI script created
├── website/                   Static site served by Apache
└── .github/workflows/ci.yml   Validates JSON, shell, and HTML
```

## Quick start (console)

Follow the guides in order: [IAM](docs/01-iam.md) → [Least privilege](docs/02-least-privilege.md) → [Launch EC2](docs/03-launch-ec2.md) → [Security group and SSH](docs/04-security-group-ssh.md) → [Deploy website](docs/05-deploy-website.md).

## Quick start (AWS CLI)

Prerequisites: AWS CLI v2 configured (`aws configure`) with a user that may create EC2 resources.

```bash
./scripts/launch-ec2-cli.sh        # creates key pair, security group, instance
./scripts/deploy.sh lab-key.pem <public-ip>
./scripts/cleanup-cli.sh           # when finished
```

## Security notes

- Never commit `.pem` or `.ppk` keys (blocked by `.gitignore`).
- Restrict SSH to your IP, never `0.0.0.0/0`.
- Don't use the root account for daily work; enable MFA.
- Free tier is limited. Terminate resources when done.

## Author

Created by **Rohit Kumar**
GitHub: [@Symbiotic-Rohit](https://github.com/Symbiotic-Rohit)

## License

MIT, see [LICENSE](LICENSE).
