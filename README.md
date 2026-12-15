# terraform-sweet-aws

Terraform modules for connecting AWS accounts to Sweet Security.

Sweet reads your cloud inventory, identities and topology through a cross-account
read-only IAM role. These modules create that role.

## Modules

| Module | Purpose |
| --- | --- |
| [`modules/account`](modules/account) | Read-only role for a single AWS account, with the AWS `ReadOnlyAccess` managed policy. |
| [`modules/account-least-privilege`](modules/account-least-privilege) | Read-only role for a single AWS account, limited to the specific API actions Sweet uses. |
| [`modules/organization`](modules/organization) | Read-only role, with the AWS `ReadOnlyAccess` managed policy, in every account of an AWS Organization. Apply it in the management account. |
| [`modules/organization-least-privilege`](modules/organization-least-privilege) | Read-only role in every account of an AWS Organization, limited to the specific API actions Sweet uses. Apply it in the management account. |

## Usage

```hcl
module "sweet" {
  source = "github.com/sweet-security/terraform-sweet-aws//modules/account-least-privilege"

  # optional
  external_id = "your-external-id"
}
```

Then apply, and finish the setup in the Sweet UI under **Deployment → Cloud Entities → + Add configuration → AWS**:

| Field | Value |
| --- | --- |
| IAM Role ARN | `role_arn` output |
| External ID | the `external_id` you set, if any |
| Regions | the regions you want monitored |
