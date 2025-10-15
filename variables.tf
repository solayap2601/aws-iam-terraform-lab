variable "aws_region" {
  description = "AWS region for resources"
  type        = string
}

variable "project_tag" {
  description = "Project tag value for all resources"
  type        = string
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket for IAM policy"
  type        = string
}

variable "iam_group_name" {
  description = "Name of the IAM group"
  type        = string
}

variable "iam_policy_name" {
  description = "Name of the IAM policy"
  type        = string
}

variable "iam_role_name" {
  description = "Name of the IAM role"
  type        = string
}

variable "iam_instance_profile_name" {
  description = "Name of the IAM instance profile"
  type        = string
}