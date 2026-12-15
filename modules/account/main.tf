data "aws_iam_policy_document" "assume_role_policy" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::151919280050:role/sweet"]
    }

    dynamic "condition" {
      for_each = local.external_id == null ? [] : [local.external_id]

      content {
        test     = "StringEquals"
        variable = "sts:ExternalId"
        values   = [condition.value]
      }
    }
  }
}

resource "aws_iam_role" "sweet" {
  description        = "Sweet role for AWS"
  name               = var.role_name
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy.json
  tags               = var.tags
}

resource "aws_iam_role_policy_attachment" "sweet_readonly_access" {
  role       = aws_iam_role.sweet.name
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}
