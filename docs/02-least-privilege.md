# 2. Basic security and least privilege

**Principle of least privilege:** give an identity only the permissions needed for its task, for only as long as needed.

## Practices
- Everything is denied by default; an explicit `Deny` always beats an `Allow`.
- Never use the root user for daily tasks; enable MFA on it.
- Use groups, not per-user policies.
- Prefer roles over long-lived access keys.
- Scope policies by action, resource, and condition (see `iam-policies/ec2-start-stop-least-privilege.json`).
- Review unused permissions with IAM Access Analyzer and "Last accessed" data.

## Exercise
1. Attach `ec2-start-stop-least-privilege.json` as a customer-managed policy.
2. Tag an instance `Env=lab`.
3. Confirm the user can stop that instance but not an untagged one.
