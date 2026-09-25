module "iam_user" {
  source   = "git::https://github.com/essanpupil/basic-infra.git//modules/resources/iam-user?ref=main"
  for_each = local.user_roles

  name = each.key
  tags = local.tags
}

data "aws_iam_policy_document" "assume_environment_role" {
  for_each = local.user_roles

  statement {
    sid     = "AssumeAssignedEnvironmentRole"
    actions = ["sts:AssumeRole"]
    resources = [
      "arn:aws:iam::${var.dev_account_id}:role/${each.value}",
      "arn:aws:iam::${var.staging_account_id}:role/${each.value}",
      "arn:aws:iam::${var.prod_account_id}:role/${each.value}",
    ]
  }
}

resource "aws_iam_user_policy" "assume_environment_role" {
  for_each = local.user_roles

  name   = "assume-${each.value}"
  user   = module.iam_user[each.key].user_name
  policy = data.aws_iam_policy_document.assume_environment_role[each.key].json
}
