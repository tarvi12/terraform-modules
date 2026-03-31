output "iam_role_name" {
  value = aws_iam_role.infra_role.id
  description = "Name of IAM role"
}
output "iam_policy_name" {
  value = aws_iam_policy.infra_policy.id
  description = "Name of IAM policy"
}
output "region" {
    value = var.region
}

output "instance_profile_name" {
  value = aws_iam_instance_profile.infra_profile.name
}