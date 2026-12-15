# organization-least-privilege

Connects an AWS Organization to Sweet. Apply it in the organization's management
account. Every account under the organization root gets the IAM role Sweet
assumes to read it, with an inline least-privilege read policy instead of the
AWS `ReadOnlyAccess` managed policy. Otherwise it's the same as
[`organization`](../organization).

Resources created:

- SSM parameter holding the name of the read-only role.
- IAM role Sweet assumes in the management account to list the organization's
  accounts, with an inline policy for the Organizations list and describe
  actions, `ec2:DescribeRegions` and `ssm:GetParameter` on the SSM parameter.
- Service-managed CloudFormation StackSet, with auto-deployment, that creates
  the read-only role in every account under the root, including accounts added
  later.
- The same read-only role in the management account, which a service-managed
  StackSet doesn't deploy to.

Every read-only role gets an inline policy listing only the read actions Sweet
uses. The list in `variables.tf` is the same as in
[`account-least-privilege`](../account-least-privilege); change both together.

Every role trusts Sweet's account, optionally conditioned on `sts:ExternalId`.

## Usage

```hcl
module "sweet" {
  source = "github.com/sweet-security/terraform-sweet-aws//modules/organization-least-privilege"

  org_root_id = "r-xxxx"

  # optional
  external_id = "your-external-id"
}
```

## Inputs

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `org_root_id` | `string` | required | Root ID of the AWS Organization (`r-...`), found in AWS Organizations > AWS accounts > Root. |
| `sweet_security_organization_role_name` | `string` | `"sweet-security-organization-role"` | Name of the role Sweet assumes in the management account to list the organization's accounts. |
| `sweet_security_role_name` | `string` | `"sweet-security-read-only"` | Name of the read-only role created in every account. |
| `ssm_parameter_name` | `string` | `"sweet-security-role-name"` | Name of the SSM parameter holding the read-only role's name. A path must start with `/`. |
| `stack_set_name` | `string` | `"sweet-security-stack-set-role-creator"` | Name of the StackSet that creates the read-only role in every account but the management account. |
| `external_id` | `string` | `null` | Optional external ID required when assuming the roles. Empty string is treated as unset. |

## Outputs

| Name | Description |
| --- | --- |
| `iam_role_arn` | ARN of the role Sweet assumes to list the organization's accounts. |
| `ssm_parameter_arn` | ARN of the SSM parameter holding the read-only role's name. |
| `external_id` | The external ID in effect, or `null`. |

## Requirements

- Terraform with the `aws` provider configured for the organization's management
  account, in the region where the SSM parameter and StackSet should be created.
- AWS Organizations with all features enabled, and trusted access for
  CloudFormation StackSets activated (CloudFormation console > StackSets, or
  `aws cloudformation activate-organizations-access`).
- Permissions to create IAM roles and inline role policies, SSM parameters and
  CloudFormation StackSets in the management account.

StackSet and SSM parameter names are unique per account and region, and role
names per account. To apply the module more than once in the same account, give
each instance its own `stack_set_name`, `ssm_parameter_name` and role names.
