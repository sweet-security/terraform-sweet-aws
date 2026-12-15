locals {
  readonly_actions = [
    "access-analyzer:ListAnalyzers",
    "acm:DescribeCertificate",
    "acm:ListCertificates",
    "acm:ListTagsForCertificate",
    "aoss:BatchGetCollection",
    "aoss:ListCollections",
    "apigateway:GET",
    "athena:GetWorkGroup",
    "athena:ListTagsForResource",
    "athena:ListWorkGroups",
    "bedrock:GetAgent",
    "bedrock:GetCustomModel",
    "bedrock:GetDataSource",
    "bedrock:GetEvaluationJob",
    "bedrock:GetGuardrail",
    "bedrock:GetKnowledgeBase",
    "bedrock:GetModelCustomizationJob",
    "bedrock:GetModelInvocationLoggingConfiguration",
    "bedrock:GetPrompt",
    "bedrock:ListAgents",
    "bedrock:ListCustomModels",
    "bedrock:ListDataSources",
    "bedrock:ListEvaluationJobs",
    "bedrock:ListFoundationModels",
    "bedrock:ListGuardrails",
    "bedrock:ListInferenceProfiles",
    "bedrock:ListKnowledgeBases",
    "bedrock:ListModelCustomizationJobs",
    "bedrock:ListPrompts",
    "bedrock:ListProvisionedModelThroughputs",
    "bedrock:ListTagsForResource",
    "cloudtrail:DescribeTrails",
    "cloudtrail:GetEventSelectors",
    "cloudtrail:GetTrailStatus",
    "cloudtrail:ListTags",
    "cloudwatch:DescribeAlarms",
    "cloudwatch:ListTagsForResource",
    "codebuild:BatchGetProjects",
    "codebuild:ListProjects",
    "cognito-identity:DescribeIdentityPool",
    "cognito-identity:ListIdentityPools",
    "cognito-idp:DescribeIdentityProvider",
    "cognito-idp:DescribeUserPool",
    "cognito-idp:ListIdentityProviders",
    "cognito-idp:ListUserPools",
    "config:DescribeConfigurationRecorderStatus",
    "config:DescribeConfigurationRecorders",
    "config:ListConfigurationRecorders",
    "dax:DescribeClusters",
    "dax:ListTags",
    "dynamodb:DescribeTable",
    "dynamodb:ListTables",
    "dynamodb:ListTagsOfResource",
    "ec2:DescribeFlowLogs",
    "ec2:DescribeImages",
    "ec2:DescribeInstanceAttribute",
    "ec2:DescribeInstances",
    "ec2:DescribeInternetGateways",
    "ec2:DescribeLaunchTemplateVersions",
    "ec2:DescribeLaunchTemplates",
    "ec2:DescribeManagedPrefixLists",
    "ec2:DescribeNatGateways",
    "ec2:DescribeNetworkAcls",
    "ec2:DescribeNetworkInterfaces",
    "ec2:DescribeRegions",
    "ec2:DescribeRouteTables",
    "ec2:DescribeSecurityGroups",
    "ec2:DescribeSnapshotAttribute",
    "ec2:DescribeSnapshots",
    "ec2:DescribeSubnets",
    "ec2:DescribeTransitGatewayAttachments",
    "ec2:DescribeTransitGatewayRouteTables",
    "ec2:DescribeTransitGateways",
    "ec2:DescribeVolumes",
    "ec2:DescribeVpcPeeringConnections",
    "ec2:DescribeVpcs",
    "ec2:GetManagedPrefixListEntries",
    "ec2:SearchTransitGatewayRoutes",
    "ecr:DescribeRepositories",
    "ecr:GetRepositoryPolicy",
    "ecs:DescribeClusters",
    "ecs:DescribeContainerInstances",
    "ecs:DescribeServices",
    "ecs:DescribeTaskDefinition",
    "ecs:DescribeTasks",
    "ecs:GetTaskProtection",
    "ecs:ListClusters",
    "ecs:ListContainerInstances",
    "ecs:ListServices",
    "ecs:ListTaskDefinitions",
    "ecs:ListTasks",
    "eks:DescribeAddon",
    "eks:DescribeCluster",
    "eks:DescribeFargateProfile",
    "eks:DescribeNodegroup",
    "eks:ListAddons",
    "eks:ListClusters",
    "eks:ListFargateProfiles",
    "eks:ListNodegroups",
    "elasticache:DescribeReplicationGroups",
    "elasticache:ListTagsForResource",
    "elasticfilesystem:DescribeBackupPolicy",
    "elasticfilesystem:DescribeFileSystemPolicy",
    "elasticfilesystem:DescribeFileSystems",
    "elasticloadbalancing:DescribeListeners",
    "elasticloadbalancing:DescribeLoadBalancerAttributes",
    "elasticloadbalancing:DescribeLoadBalancers",
    "elasticloadbalancing:DescribeRules",
    "elasticloadbalancing:DescribeTags",
    "elasticloadbalancing:DescribeTargetGroupAttributes",
    "elasticloadbalancing:DescribeTargetGroups",
    "elasticloadbalancing:DescribeTargetHealth",
    "elasticmapreduce:DescribeCluster",
    "elasticmapreduce:ListClusters",
    "es:DescribeDomains",
    "es:ListDomainNames",
    "iam:GenerateCredentialReport",
    "iam:GetAccountPasswordPolicy",
    "iam:GetAccountSummary",
    "iam:GetCredentialReport",
    "iam:GetGroup",
    "iam:GetGroupPolicy",
    "iam:GetOpenIDConnectProvider",
    "iam:GetPolicy",
    "iam:GetPolicyVersion",
    "iam:GetRole",
    "iam:GetRolePolicy",
    "iam:GetSAMLProvider",
    "iam:GetUser",
    "iam:GetUserPolicy",
    "iam:ListAccountAliases",
    "iam:ListAttachedGroupPolicies",
    "iam:ListAttachedRolePolicies",
    "iam:ListAttachedUserPolicies",
    "iam:ListGroupPolicies",
    "iam:ListGroups",
    "iam:ListGroupsForUser",
    "iam:ListInstanceProfiles",
    "iam:ListMFADevices",
    "iam:ListOpenIDConnectProviders",
    "iam:ListRolePolicies",
    "iam:ListRoles",
    "iam:ListSAMLProviders",
    "iam:ListServerCertificates",
    "iam:ListServiceSpecificCredentials",
    "iam:ListUserPolicies",
    "iam:ListUsers",
    "iam:ListVirtualMFADevices",
    "kafka:DescribeClusterV2",
    "kafka:ListClustersV2",
    "kafka:ListNodes",
    "kms:DescribeKey",
    "kms:GetKeyPolicy",
    "kms:GetKeyRotationStatus",
    "kms:ListAliases",
    "kms:ListKeyRotations",
    "kms:ListKeys",
    "kms:ListResourceTags",
    "lambda:GetCodeSigningConfig",
    "lambda:GetFunction",
    "lambda:GetFunctionCodeSigningConfig",
    "lambda:GetFunctionConcurrency",
    "lambda:GetFunctionUrlConfig",
    "lambda:GetPolicy",
    "lambda:GetRuntimeManagementConfig",
    "lambda:ListFunctionUrlConfigs",
    "lambda:ListFunctions",
    "lambda:ListTags",
    "logs:DescribeLogGroups",
    "logs:DescribeMetricFilters",
    "macie2:ListMembers",
    "network-firewall:DescribeFirewall",
    "network-firewall:ListFirewalls",
    "networkmanager:GetCoreNetwork",
    "networkmanager:GetNetworkRoutes",
    "networkmanager:ListAttachments",
    "networkmanager:ListCoreNetworks",
    "rds:DescribeDBClusterSnapshotAttributes",
    "rds:DescribeDBClusterSnapshots",
    "rds:DescribeDBInstances",
    "rds:DescribeDBSnapshotAttributes",
    "rds:DescribeDBSnapshots",
    "redshift:DescribeClusters",
    "redshift:DescribeLoggingStatus",
    "route53:GetHostedZone",
    "route53:ListHostedZones",
    "route53:ListQueryLoggingConfigs",
    "route53:ListTagsForResource",
    "route53:ListTagsForResources",
    "s3:GetAccountPublicAccessBlock",
    "s3:GetBucketAcl",
    "s3:GetBucketLocation",
    "s3:GetBucketLogging",
    "s3:GetBucketNotification",
    "s3:GetBucketPolicy",
    "s3:GetBucketPolicyStatus",
    "s3:GetBucketPublicAccessBlock",
    "s3:GetBucketTagging",
    "s3:GetBucketVersioning",
    "s3:GetEncryptionConfiguration",
    "s3:ListAllMyBuckets",
    "sagemaker:DescribeApp",
    "sagemaker:DescribeDataQualityJobDefinition",
    "sagemaker:DescribeDomain",
    "sagemaker:DescribeEndpoint",
    "sagemaker:DescribeEndpointConfig",
    "sagemaker:DescribeModel",
    "sagemaker:DescribeModelBiasJobDefinition",
    "sagemaker:DescribeModelExplainabilityJobDefinition",
    "sagemaker:DescribeModelQualityJobDefinition",
    "sagemaker:DescribeMonitoringSchedule",
    "sagemaker:DescribeNotebookInstance",
    "sagemaker:DescribeTrainingJob",
    "sagemaker:ListApps",
    "sagemaker:ListDataQualityJobDefinitions",
    "sagemaker:ListDomains",
    "sagemaker:ListEndpointConfigs",
    "sagemaker:ListEndpoints",
    "sagemaker:ListModelBiasJobDefinitions",
    "sagemaker:ListModelExplainabilityJobDefinitions",
    "sagemaker:ListModelQualityJobDefinitions",
    "sagemaker:ListModels",
    "sagemaker:ListMonitoringSchedules",
    "sagemaker:ListNotebookInstances",
    "sagemaker:ListTags",
    "sagemaker:ListTrainingJobs",
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetResourcePolicy",
    "secretsmanager:ListSecrets",
    "securityhub:DescribeHub",
    "securityhub:ListTagsForResource",
    "sns:GetTopicAttributes",
    "sns:ListTagsForResource",
    "sns:ListTopics",
    "sqs:GetQueueAttributes",
    "sqs:ListQueueTags",
    "sqs:ListQueues",
    "ssm:DescribeDocument",
    "ssm:DescribeDocumentPermission",
    "ssm:DescribeInstanceInformation",
    "ssm:DescribeParameters",
    "ssm:GetParameters",
    "ssm:ListComplianceItems",
    "ssm:ListDocuments",
    "ssm:ListTagsForResource",
    "sts:GetCallerIdentity",
    "wafv2:GetWebACLForResource"
  ]
  external_id = var.external_id == null || var.external_id == "" ? null : var.external_id
}

variable "org_root_id" {
  description = "Root ID of the AWS Organization (r-...), found in AWS Organizations > AWS accounts > Root. Sweet Security's read-only role is deployed to every account under it."
  type        = string

  validation {
    condition     = can(regex("^r-[0-9a-z]{4,32}$", var.org_root_id))
    error_message = "Must be the organization's root ID (r-...)."
  }
}

variable "sweet_security_organization_role_name" {
  description = "Name of the role Sweet Security assumes in the management account to list the organization's accounts."
  type        = string
  default     = "sweet-security-organization-role"
}

variable "sweet_security_role_name" {
  description = "Name of the read-only role created in every account for Sweet Security's cloud visibility."
  type        = string
  default     = "sweet-security-read-only"
}

variable "ssm_parameter_name" {
  description = "Name of the SSM parameter holding the per-account role name."
  type        = string
  default     = "sweet-security-role-name"

  validation {
    condition     = can(regex("^([\\w.-]+|(/[\\w.-]+){1,15})$", var.ssm_parameter_name)) && !can(regex("^/?(?i:aws|ssm)", var.ssm_parameter_name))
    error_message = "Must be letters, digits or _.-, or a path of up to 15 such levels that starts with / (e.g. /sweet/role-name), and can't start with aws or ssm."
  }
}

variable "stack_set_name" {
  description = "Name of the StackSet that creates the read-only role in every account but the management account."
  type        = string
  default     = "sweet-security-stack-set-role-creator"

  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9-]{0,127}$", var.stack_set_name))
    error_message = "A StackSet name is 1 to 128 letters, digits or hyphens, and starts with a letter."
  }
}

variable "external_id" {
  description = "Optional. The external ID Sweet Security presents when it assumes the roles. Enter the same value in Sweet. Empty string is treated as unset."
  type        = string
  default     = null

  validation {
    condition     = var.external_id == null || var.external_id == "" || (can(regex("^[\\w+=,.@:/-]{2,}$", var.external_id)) && try(length(var.external_id) <= 1224, false))
    error_message = "The external ID must be 2 to 1224 letters, digits or _+=,.@:/- (no spaces), or empty."
  }
}
