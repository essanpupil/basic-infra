module "iam_user" {
  source   = "../../../modules/resources/iam-user"
  for_each = local.user_roles

  name = each.key
  tags = local.tags
}

data "aws_iam_policy_document" "assume_dev_role" {
  for_each = local.user_roles

  statement {
    sid       = "AssumeAssignedDevRole"
    actions   = ["sts:AssumeRole"]
    resources = ["arn:aws:iam::${var.dev_account_id}:role/${each.value}"]
  }
}

resource "aws_iam_user_policy" "assume_dev_role" {
  for_each = local.user_roles

  name   = "assume-${each.value}"
  user   = module.iam_user[each.key].user_name
  policy = data.aws_iam_policy_document.assume_dev_role[each.key].json
}
