**🚀 Terraform VPC Module with (Public,Private)Subnets , IGW, NAT, Route Tables**

**📌 Overview**
This Terraform configuration provisions:

    1. Vpc
    2. Public subnet
    3. Private subnet
    4. InternetGateway
    5. NatGateway
    6. RouteTable for each subnet and their association with corresponding subnets.

**🏗️ Architecture**

VPC: vpc_id (custom, user-defined)
│
├── Public Subnet: public_subnet_id
│   ├── Bastion Host (aws_instance.bastion-host)
│   │   ├── Security Group: public_sg (SSH: YOUR_IP/32)
│   │   └── Optional Elastic IP
│   └── Route Table → Internet Gateway
│
└── Private Subnet: private_subnet_id
    ├── Private EC2 (aws_instance.ec2-instance)
    │   ├── Security Group: private_sg (SSH: bastion SG)
    │   └── IAM Instance Profile
    └── Route Table → ( NAT Gateway for outbound)

**⚙️ Resources Created**

1. VPC (custom,user-defined)
Resource: vpc_id
Purpose: safe and scalable networking

2. SUBNETS:
    a.) Public-Subnet:
        . Hosts: Bastion Host (EC2)
        . Route Table → Internet Gateway
        . Security Group: public_sg (SSH open to your IP)
        . Optional: Elastic IP for stable public IP

    b.) Private-Subnet:
        . Hosts: Private EC2
        . Route Table → No direct internet (optional NAT for outbound)
        . Security Group: private_sg (SSH only from bastion SG)
        . Route Table -> Nat Gateway

3. INTERNET GATEWAY:
    . Provides internet access to resources within vpc
    . Provides internet access for public subnet
    . Associated with Public Route Table

4. NAT GATEWAY:
    . Provides internet access for private subnet
    . Associated with Private Route Table

5. Route Tables:
        a.) Public Route Table
            0.0.0.0/0 → Internet Gateway

        b.) Private Route Table
            0.0.0.0/0 -> NAT 

6. Security Groups:
        a.) public_sg: SSH open to your IP
        b.) private_sg: SSH restricted to bastion SG 

7. IAM Instance Profile:
    . Attached to private EC2 for AWS permissions

📥 **Input Variables :**

         Variable	            Description
    1. vpc_name	                Name of VPC (used for tagging)
    2. vpc_id	                VPC ID
    3. public_subnet_id	        Public subnet ID
    4. private_subnet_id	    Private subnet ID
    5. allowed_ssh_ip	        List of CIDR blocks allowed for SSH to private EC2
    6. iam_instance_profile	    IAM role attached to private EC2

**📤 Outputs:**

        Output	                            Description
    1. vpc_id                               VPC ID
    2. vpc_name	                            Name of VPC created
    3. public_subnet_id                     Public Subnet ID
    4. private_subnet_id                    Private Subnet ID

**Visual Architecture Diagram:**

                   ┌────────────────────|
                   │      VPC           | 
                   │   vpc_id/custom    | 
                   └─────────┬──────────|
                             │
           ┌─────────────────┴─────────────────┐
           │                                   │
   ┌───────────────┐                     ┌───────────────┐
   │ Public Subnet │                     │ Private Subnet│
   │ public_subnet │                     │ private_subnet│
   └───────┬───────┘                     └───────┬───────┘
           │                                     │
           │                                     │
┌────────────────────┐                  ┌────────────────────┐
│ Bastion Host EC2   │                  │ Private EC2        │
│ aws_instance       │                  │ aws_instance       │
│ public_sg          │                  │ private_sg         │
│ Elastic IP (opt)   │                  │ IAM Instance Profile│
└────────────────────┘                  └─────────|───────────┘
           │                                      |
           │                                      |
     ┌────────────┐                         ┌────────────-|
     │ Internet   │                         |  NAT        |
     │ Gateway    │                         |  Gateway    |
     └────────────┘                         |-------------|
     
**🚀 Usage:**

1. Initialize Terraform
terraform init

2. Create terraform.tfvars
    . vpc_name = "tarvi-vpc"
    . cidr_block = "10.0.0.0/16"
    . public_subnet_cidr = "10.0.1.0/24"
    . private_subnet_cidr = "10.0.2.0/24"
    . iam_instance_profile = "your-iam-role"

3. Plan
terraform plan

4. Apply
terraform apply

**NOTES:**

1. **Instance Profile / IAM Role Overview:**

    # IAM Policy → attached to → IAM Role → wrapped in → Instance Profile → attached to → EC2
    👉 EC2 only understands Instance Profile, not Role directly

    An IAM Instance Profile attaches an IAM role to an EC2 instance.
    This allows the EC2 to call AWS APIs securely, e.g., S3, DynamoDB, CloudWatch, etc.
    Without an instance profile, the EC2 cannot access AWS services programmatically.

    # ❗ Why S3 / VPC don’t need profiles

    🔹 S3
    It’s a storage service
    It does NOT run code
    It does NOT “call AWS APIs”
    👉 So no role/profile needed

2. # 🎯 Why it's better to use Elastic IP for Bastion

    Your bastion is your entry point.

    # Without EIP:
    ssh ec2-user@<IP>

    IP changes → connection breaks ❌
    You must check new IP every time 😑

    # With EIP:
    ssh ec2-user@<STATIC-IP>

    Always same IP ✅

    Works with:
    . SSH configs
    . Scripts
    . Team access

**🧹 Destroy Infrastructure**
terraform destroy

**📌 Future Improvements**
Add Elastic IP for Bastion Host

