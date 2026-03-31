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
variable "vpc_name" {
    description = "The name of the VPC where the EC2 instances are launched."
    type        = string
}
variable "vpc_id" {
    description = "The ID of the VPC where the EC2 instances are launched."
    type        = string
}
variable "public_subnet_id" {
    description = "The ID of the public subnet to launch the EC2 instance in."
    type        = string    
}
variable "private_subnet_id" {
    description = "The ID of the private subnet to launch the EC2 instance in."
    type        = string    
}
variable "allowed_ssh_ip" {
    description = "The CIDR block to allow SSH access from."
    type        = list(string)    
}
variable "iam_instance_profile" {
  type = string
}