# IAM Group
resource "aws_iam_group" "main" {
  name = var.iam_group_name
}

# IAM Policy
resource "aws_iam_policy" "main" {
  name        = var.iam_policy_name
  description = "Policy for S3 bucket write access"
  policy = templatefile("${path.module}/policy.json", {
    bucket_name = var.s3_bucket_name
  })

  tags = {
    Project = var.project_tag
  }
}

# IAM Role
resource "aws_iam_role" "main" {
  name = var.iam_role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Project = var.project_tag
  }
}

# Attach policy to role
resource "aws_iam_role_policy_attachment" "main" {
  role       = aws_iam_role.main.name
  policy_arn = aws_iam_policy.main.arn
}

# IAM Instance Profile
resource "aws_iam_instance_profile" "main" {
  name = var.iam_instance_profile_name
  role = aws_iam_role.main.name

  tags = {
    Project = var.project_tag
  }
}