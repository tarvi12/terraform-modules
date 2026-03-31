output "bucket_name" {
    description = "The name of the S3 bucket."
    value       = module.s3.bucket_name
  
}
output "dynamodb_table_name"{
    description = "The name of the DynamoDB table for state locking."
    value       = module.s3.dynamodb_table_name
}  
output "vpc_id" {
    description = "The ID of the VPC."
    value = module.vpc.vpc_id
  
}
output "vpc_name" {
    description = "Name of VPC"
    value = module.vpc.vpc_name
  
}
output "public_subnet_id" {
    value = module.vpc.public_subnet_id
}
output "private_subnet_id" {
    value = module.vpc.private_subnet_id
}
output "iam_role_name" {
  value = module.iam.iam_role_name
  description = "Name of IAM role"
}
output "iam_policy_name" {
  value = module.iam.iam_policy_name
  description = "Name of IAM policy"
}
output "region" {
    value = var.region
}
