output "iam_group_name" {
  description = "Name of the created IAM group"
  value       = aws_iam_group.main.name
}

output "iam_policy_arn" {
  description = "ARN of the created IAM policy"
  value       = aws_iam_policy.main.arn
}

output "iam_role_arn" {
  description = "ARN of the created IAM role"
  value       = aws_iam_role.main.arn
}

output "iam_instance_profile_name" {
  description = "Name of the created IAM instance profile"
  value       = aws_iam_instance_profile.main.name
}