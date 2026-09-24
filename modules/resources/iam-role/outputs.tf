output "role_arn" {
  description = "IAM role ARN. Depends on all managed policy attachments."
  value       = aws_iam_role.this.arn
  depends_on  = [aws_iam_role_policy_attachment.managed]
}

output "role_name" {
  description = "IAM role name."
  value       = aws_iam_role.this.name
}
