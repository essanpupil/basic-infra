module "iam_user" {
  source   = "../../../../modules/resources/iam-user"
  for_each = toset(local.user_names)

  name = each.value
  tags = local.tags
}
