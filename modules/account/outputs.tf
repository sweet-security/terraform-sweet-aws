output "role_arn" {
  description = "ARN of the sweet role to assume."
  value       = aws_iam_role.sweet.arn
}

output "external_id" {
  description = "ExternalId required when assuming the role. Null if not configured."
  value       = local.external_id
}
