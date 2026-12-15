# account

Creates the IAM role Sweet assumes to read a single AWS account, with the AWS
`ReadOnlyAccess` managed policy attached. For a role limited to the specific API
actions Sweet uses, see [`account-least-privilege`](../account-least-privilege).

Resources created:

- IAM role trusting Sweet's account, optionally
  conditioned on `sts:ExternalId`.
- Attachment of the AWS managed `ReadOnlyAccess` policy to the role.

## Usage

```hcl
module "sweet" {
  source = "github.com/sweet-security/terraform-sweet-aws//modules/account"

  role_name   = "sweet-security-readonly"
  external_id = "your-external-id"
  tags        = {}
}
```

## Inputs

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `role_name` | `string` | `"sweet-security-readonly"` | Name of the IAM role. |
| `external_id` | `string` | `null` | Optional external ID required when assuming the role. Empty string is treated as unset. |
| `tags` | `map(string)` | `{}` | Tags applied to the IAM role. Not required by Sweet. |

## Outputs

| Name | Description |
| --- | --- |
| `role_arn` | Role ARN — paste into **IAM Role ARN** in the Sweet UI. |
| `external_id` | The external ID in effect, or `null`. |

## Requirements

- Terraform with the `aws` provider configured for the account you want monitored.
- Permissions to create IAM roles and attach managed policies in that account.
