variable "bucket_name" {
  description = "The name of the S3 bucket."
  type        = string
}
variable "dynamodb_table_name" {
    description = "The name of the DynamoDB table for state locking."
    type        = string
}
variable "vpc_name" {
    type = string
    description = "The name of the VPC."
}
variable "cidr_block" {
    type = string
    description = "The CIDR block for the VPC." 
  
}
variable "public_subnet_cidr" {
    type = string
    description = "The CIDR block for the public subnet."
  
}
variable "private_subnet_cidr" {
    type = string
    description = "The CIDR block for the private subnet."
  
}
variable "allowed_ssh_ip" {
    description = "The CIDR block to allow SSH access from."
    type        = list(string)    
}
variable "ami_id" {
    description = "The ID of the AMI to use for the EC2 instance."
    type        = string    
}
variable "instance_type" {
    description = "The type of the EC2 instance."
    type        = string    
}
variable "key_name" {
    description = "The name of the key pair to use for SSH access to the EC2 instance."
    type        = string    
}
variable "iam_role_name" {
  type        = string
  description = "Name of IAM role"
}
variable "iam_policy_name" {
  type        = string
  description = "Name of IAM policy"
}
variable "region" {
  type = string
}
variable "iam_instance_profile" {
  type = string
}
