variable "iam_role_name" {
  type        = string
  description = "Name of IAM role"
}
variable "iam_policy_name" {
  type        = string
  description = "Name of IAM policy"
}
variable "bucket_name" {
  type = string
}

variable "dynamodb_table_name" {
  type = string
}

variable "region" {
  type = string
}
