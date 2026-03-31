module "s3" {
    source = "./Modules/s3"
    bucket_name = var.bucket_name
    dynamodb_table_name = var.dynamodb_table_name
}
module "vpc" {
    source = "./Modules/vpc"

    vpc_name = var.vpc_name
    cidr_block = var.cidr_block
    public_subnet_cidr = var.public_subnet_cidr
    private_subnet_cidr = var.private_subnet_cidr

}
module "ec2" {
    source = "./Modules/EC2"

    ami_id = var.ami_id
    instance_type = var.instance_type
    key_name = var.key_name
    vpc_name = var.vpc_name
    allowed_ssh_ip = var.allowed_ssh_ip
    
    vpc_id = module.vpc.vpc_id      ## vpc_id is created in vpc module i.e different module,so we are using module instead of var
    public_subnet_id = module.vpc.public_subnet_id
    private_subnet_id = module.vpc.private_subnet_id
    iam_instance_profile = module.iam.instance_profile_name
}
  

module "iam" {
    source = "./Modules/iam"

    iam_role_name =  var.iam_role_name
    iam_policy_name = var.iam_policy_name
    region = var.region
    bucket_name = module.s3.bucket_name
    dynamodb_table_name = module.s3.dynamodb_table_name
  
}