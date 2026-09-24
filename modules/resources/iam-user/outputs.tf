output "user_arn" {
  description = "IAM user ARN."
  value       = aws_iam_user.this.arn
}

output "user_name" {
  description = "IAM user name."
  value       = aws_iam_user.this.name
}

output "user_id" {
  description = "Stable, unique IAM user ID."
  value       = aws_iam_user.this.unique_id
}
