# 1. IAM: users, groups, roles, policies

| Concept | Meaning |
|---------|---------|
| User | Identity for a person or app with its own credentials |
| Group | Collection of users; permissions attached to the group are inherited |
| Role | Temporary identity assumed by a service or user, no long-term credentials |
| Policy | JSON document that allows or denies actions on resources |

## Steps
1. Console → **IAM** → **User groups** → **Create group** → name `Developers`.
2. Attach `AmazonEC2ReadOnlyAccess`.
3. **Users** → **Create user** (e.g. `lab-user`) → add to `Developers`.
4. Enable console access and require a password change.
5. Sign in as `lab-user` and try to launch an instance. It should be denied.
6. Back as admin, attach a broader policy and retry to see the difference.

## Create a role for EC2
1. IAM → **Roles** → **Create role** → trusted entity **AWS service → EC2**.
2. Attach `AmazonS3ReadOnlyAccess`.
3. Attach it to an instance later via **Actions → Security → Modify IAM role**.

See [`iam-policies/`](../iam-policies) for sample policies.
