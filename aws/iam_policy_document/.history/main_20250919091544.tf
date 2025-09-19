data "aws_caller_identity" "current" {}

data "aws_connect_instance" "this" {
  instance_id = var.instance_id
}

# resource "aws_kms_alias" "this" {
#   name          = "alias/${data.aws_connect_instance.this.instance_alias}-key"
#   target_key_id = aws_kms_key.this.key_id
# }

# resource "aws_kms_key" "this" {
#   description             = var.description
#   enable_key_rotation     = var.enable_key_rotation
#   deletion_window_in_days = var.deletion_window_in_days
#   rotation_period_in_days = var.rotation_period_in_days
#   multi_region            = var.multi_region
#   tags                    = var.tags

#   policy = aws_iam_policy.this["tf-policy_document"]
# }

resource "aws_iam_policy" "this" {
  name   = "tf-policy_document"
  policy = data.aws_iam_policy_document.this.json
}

output "policy_attributes" {
  value = data.aws_iam_policy_document.this[*]
}

data "aws_iam_policy_document" "this" {
  statement {
    sid       = "Enable IAM User Permissions"
    effect    = "Allow"
    actions   = ["kms:*"]
    resources = ["*"]
  }
  statement {
    sid    = "Allow administration of the key"
    effect = "Allow"
    actions = [
      "kms:ReplicateKey",
      "kms:Create*",
      "kms:Describe*",
      "kms:Enable*",
      "kms:List*",
      "kms:Put*",
      "kms:Update*",
      "kms:Revoke*",
      "kms:Disable*",
      "kms:Get*",
      "kms:Delete*",
      "kms:ScheduleKeyDeletion",
      "kms:CancelKeyDeletion"
    ]
    resources = ["*"]
  }
  statement {
    sid    = "Allow use of the key"
    effect = "Allow"
    actions = [
      "kms:DescribeKey",
      "kms:Encrypt",
      "kms:Decrypt",
      "kms:ReEncrypt*",
      "kms:GenerateDataKey",
      "kms:GenerateDataKeyWithoutPlaintext"
    ]
    resources = ["*"]
  }
}

# jsonencode({
#     Version = "2012-10-17"
#     Id      = "key-default-1"

#     Statement = [
#       {
#         Sid    = "Enable IAM User Permissions"
#         Effect = "Allow"
#         Principal = {
#           AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
#         },
#         Action   = "kms:*"
#         Resource = "*"
#       },
#       {
#         Sid    = "Allow administration of the key"
#         Effect = "Allow"
#         Principal = {
#           AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:user/Alice"
#         },
#         Action = [
#           "kms:ReplicateKey",
#           "kms:Create*",
#           "kms:Describe*",
#           "kms:Enable*",
#           "kms:List*",
#           "kms:Put*",
#           "kms:Update*",
#           "kms:Revoke*",
#           "kms:Disable*",
#           "kms:Get*",
#           "kms:Delete*",
#           "kms:ScheduleKeyDeletion",
#           "kms:CancelKeyDeletion"
#         ],
#         Resource = "*"
#       },
#       {
#         Sid    = "Allow use of the key"
#         Effect = "Allow"
#         Principal = {
#           AWS = "arn:aws:lambda::${data.aws_caller_identity.current.account_id}:function:*"
#         },
#         Action = [
#           "kms:DescribeKey",
#           "kms:Encrypt",
#           "kms:Decrypt",
#           "kms:ReEncrypt*",
#           "kms:GenerateDataKey",
#           "kms:GenerateDataKeyWithoutPlaintext"
#         ],
#         Resource = "*"
#       }
#     ]
#   })