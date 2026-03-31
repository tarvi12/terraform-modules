**🚀 Terraform EC2 Setup with Bastion Host (Public + Private Instance)**

**📌 Overview**
This Terraform configuration provisions:

. A Public EC2 instance (Bastion Host)
. A Private EC2 instance
. Security groups with controlled SSH access for each subnet
. Deployment inside  customised VPC and subnets

**🏗️ Architecture**

VPC (Customised VPC)
│
├── Public Subnet
│   └── Bastion Host (Public EC2)
│        └── SSH: Open (0.0.0.0/0)
│
└── Private Subnet
    └── Private EC2 Instance
         └── SSH: Restricted (allowed_ssh_ip)


**⚙️ Resources Created**

🖥️ EC2 Instances :

1. Bastion Host (Public EC2)
Resource: aws_instance.bastion-host
Located in: Public Subnet
Public IP: ✅ Enabled
Purpose: SSH access entry point

2. Private EC2 Instance
Resource: aws_instance.ec2-instance
Located in: Private Subnet
Public IP: ❌ Not assigned
Uses IAM Instance Profile

3. 🔐 Security Groups :
    a. Public Security Group (public_sg)
        SSH (Port 22): open for all (0.0.0.0/0) ⚠️
        Outbound: Allowed to all

    b. Private Security Group (private_sg)
        SSH (Port 22): Restricted to:
        allowed_ssh_ip = ["YOUR_IP/32"]
        Outbound: Allowed to all

📥 **Input Variables :**

        Variable	            Description
    1.  ami_id	                AMI ID for EC2 instances
    2.  instance_type	        EC2 instance type
    3.  key_name	            SSH key pair name
    4.  vpc_name	            Name of VPC (used for tagging)
    5.  vpc_id	                VPC ID
    6.  public_subnet_id	    Public subnet ID
    7. private_subnet_id	    Private subnet ID
    8. allowed_ssh_ip	        List of CIDR blocks allowed for SSH to private EC2
    9. iam_instance_profile	    IAM role attached to private EC2

**📤 Outputs:**

        Output	                            Description
        1. public_ec2_instance_id	        Bastion host instance ID
        2. private_ec2_instance_id	        Private EC2 instance ID

**🚀 Usage:**

1. Initialize Terraform
terraform init

2. Create terraform.tfvars
ami_id               = "ami-xxxxxxxx"
instance_type        = "t2.micro"
key_name             = "your-keypair"

vpc_name             = "my-vpc"
vpc_id               = "vpc-xxxxxx"

public_subnet_id     = "subnet-xxxxxx"
private_subnet_id    = "subnet-xxxxxx"

allowed_ssh_ip       = ["YOUR_PUBLIC_IP/32"]

iam_instance_profile = "your-iam-role"
## Instance Profile is a container to attach a Role to EC2 , As EC2 Instances cannot attach IAM Role directly .

3. Plan
terraform plan

4. Apply
terraform apply

**🔑 SSH Access Flow:**
Step 1: Connect to Bastion Host
ssh -i your-key.pem ec2-user@<PUBLIC_IP>

Step 2: Connect to Private EC2 from Bastion
ssh ec2-user@<PRIVATE_IP>

**🔒 Security Notes :**

⚠️ Public EC2 allows SSH from 0.0.0.0/0 (not recommended for production)
✅ Private EC2 is protected via allowed_ssh_ip

**🔐 Best practice:**
Restrict public SG to your IP
Use Bastion host as the only entry point

**🧹 Destroy Infrastructure**
terraform destroy

**📌 Future Improvements**
Add Elastic IP for Bastion Host
Use SSM Session Manager instead of SSH