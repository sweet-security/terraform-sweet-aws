data "aws_iam_policy_document" "assume_role_policy" {
  statement {
    effect = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type = "AWS"
      identifiers = ["arn:aws:iam::151919280050:role/sweet"]
    }

    dynamic "condition" {
      for_each = local.external_id == null ? [] : [local.external_id]

      content {
        test = "StringEquals"
        variable = "sts:ExternalId"
        values = [condition.value]
      }
    }
  }
}

data "aws_iam_policy_document" "sweet_readonly_permissions" {
  statement {
    sid = "ReadOnlyPermissions"
    effect = "Allow"
    actions = sort(distinct(local.readonly_actions))
    resources = ["*"]
  }
}

resource "aws_iam_policy" "sweet_readonly_policy" {
  name = var.role_name
  description = "Read-only permissions for Sweet"
  policy = data.aws_iam_policy_document.sweet_readonly_permissions.json
  tags = var.tags
}

resource "aws_iam_role" "sweet" {
  description = "Sweet role for AWS"
  name = var.role_name
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy.json
  tags = var.tags
}

resource "aws_iam_role_policy_attachment" "sweet_policy_attachment" {
  role = aws_iam_role.sweet.id
  policy_arn = aws_iam_policy.sweet_readonly_policy.arn
}
