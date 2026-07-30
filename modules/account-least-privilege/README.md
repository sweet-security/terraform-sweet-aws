# account-least-privilege

Creates the IAM role Sweet assumes to read a single AWS account, with an explicit
least-privilege read policy instead of the AWS `ReadOnlyAccess` managed policy.

Resources created:

- IAM role trusting Sweet's account, optionally
  conditioned on `sts:ExternalId`.
- Customer-managed policy listing only the read actions Sweet uses, attached to that role.

## Usage

```hcl
module "sweet" {
  source = "github.com/sweet-security/terraform-sweet-aws//modules/account-least-privilege"

  role_name   = "sweet-security-readonly"
  external_id = "your-external-id"
  tags        = {}
}
```

## Inputs

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `role_name` | `string` | `"sweet-security-readonly"` | Name of the IAM role. Also used as the policy name. |
| `external_id` | `string` | `null` | Optional external ID required when assuming the role. Empty string is treated as unset. |
| `tags` | `map(string)` | `{}` | Tags applied to the role and policy. Not required by Sweet. |

## Outputs

| Name | Description |
| --- | --- |
| `role_arn` | Role ARN — paste into **IAM Role ARN** in the Sweet UI. |
| `external_id` | The external ID in effect, or `null`. |

## Requirements

- Terraform with the `aws` provider configured for the account you want monitored.
- Permissions to create IAM roles and policies in that account.
