**🚀 Terraform AWS Infrastructure (Root Module)**

**📌 Overview**
This Terraform root module provisions a complete AWS infrastructure using modular components:
1. S3 + DynamoDB -> Remote Backend (state storage + locking)
2. VPC -> Custom Networking (Public,Private Subnets,IGW,NAT,Route Tables)
3. EC2 -> Bastion Host(Public Subnet)+Private EC2
4. IAM -> Role,Policy and Instance Profile


**🏗️ Architecture**

                        AWS Account
                             │
        ┌────────────────────┼────────────────────┐
        │                    │                    │
   ┌──────────┐        ┌──────────┐        ┌──────────┐
   │   S3     │        │ DynamoDB │        │   IAM    │
   │ Backend  │        │ Locking  │        │ Role/Profile
   └────┬─────┘        └────┬─────┘        └────┬─────┘
        │                   │                   │
        └──────────────┬────┴───────────────────┘
                       │
                   ┌────────┐
                   │  VPC   │
                   └───┬────┘
                       │
        ┌──────────────┼──────────────┐
        │                             │
┌───────────────┐             ┌───────────────┐
│ Public Subnet │             │ Private Subnet│
└───────┬───────┘             └───────┬───────┘
        │                             │
┌───────────────┐             ┌───────────────┐
│ Bastion EC2   │ ─────────▶ │  Private EC2   │
│ (Public IP)   │   SSH       │ (No Public IP)│
└───────────────┘             └───────────────┘

**📁 Project Structure:**

.
|-> main.tf             ## Root Module calls all modules
|-> variables.tf        ## Input variables to modules
|-> outputs.tf          ## Output variables
|-> terraform.tfvars    ## Default values    
|-> backend.tf          ## Remote Backend Configuration
|
|-----Modules/
        |-> S3
        |-> VPC
        |-> EC2
        |-> IAM

**⚙️ Module Configuration:**

**🪣 S3 Module**
1. Creates S3 bucket for storing Terraform state file
2. Creates DynamoDB to enable Locking of state file
3. Enables Versioning and Encryption
4. Remote Backend configuration is provided in backend.tf

**VPC Module**
1. Creates VPC ,Subnets ,IGW and NAT and Route Table for each Subnet.

NOTE:
. EC2 Module has dependency on this Module like vpc_id ,public_subnet_id and private_subnet_id.

**EC2 Module**
1. Deploys (Bastion Host + Private EC2)
2. Uses Instance Profile for EC2 to assume IAM Role

NOTE:
.  EC2 Module has dependency on this VPC Module like vpc_id ,public_subnet_id and private_subnet_id and these ids will be generated after resources are generated.

**IAM Module**
1. Creates IAM Policy,Role and Instance Profile
2. Following Least Privilege Access to:
    . S3 ,DynamoDB 
    . VPC operations
    . EC2 operations

**backend.tf**
Remote Backend Configuration 
NOTE:
Enable Encryption : true
Key here defines path to your state file

**🚀 Usage**
terraform init
terraform plan
terraform apply

**🔑 Access Flow**
1. SSH to Bastion:
    ssh -i key.pem ec2-user@<BASTION_PUBLIC_IP>

2. SSH to private-EC2
    ssh ec2-user@<PRIVATE_IP>

    **📤 Outputs**
    . VPC ID
    . Subnet IDs
    . Bastion Public IP
    . Private EC2 Instance ID
    . IAM Instance Profile

**🔐 Security Best Practices**

    . Restrict SSH to YOUR_IP/32
    . Use bastion host for private access
    . Use IAM roles instead of credentials
    . Enable S3 versioning & encryption
    . Use DynamoDB for state locking

**🧹 Destroy Infrastructure**
terraform destroy

**📌 Future Improvements**
. Add Elastic IP for bastion
. Replace SSH with SSM Session Manager
. Multi-environment support

**🤝 Contributing**
Feel free to improve and extend this project.

**IMPORTANT CONCEPTS:**
Q.How Root modules helps with Infrastructure ??
Root module calls Child module -> Root variables → passed to → Child module variables → resources created
                                               ↓
                                   Child outputs → Root outputs / other modules

Q.How do modules communicate in Terraform?”
“Modules are isolated. We pass values using input variables and outputs — direct resource referencing across modules is not allowed.”
Core Issue (VERY IMPORTANT)

Each module is isolated
👉 A module can ONLY access:
Its own resources ✅
Its input variables (var.*) ✅
Its child module outputs (module.*) ✅

👉 It CANNOT access:
Resources from another module ❌
Resources from root ❌
VPC module:
  creates → VPC + subnets
  outputs → vpc_id, 
  
WORKFLOW:

Root module calls Child module -> root modules variables passes values to child module variables (.tfvars contains default values) ex- vpc_name,subnet_cidr -> child module will be created ex-vpc -> vpc_id,subnet_id(resource attribute -i.e resources created after terraform apply) will be created after resource(VPC) creation -> o/p of child module must have these values if i want to use it later or want to display it to o/p later.

Q.HOW TO DECIDE WHERE TO DEFINE VARIABLES?
    Child module variables:
     . If the module is creating it ex-> VPC module is creating vpc_id , so vpc_id isn't needed in vpc variable.tf but EC2 needs value of vpc_id for resource creation , so we must define vpc_id in ec2 variable.tf

    Root module variables:
     .define only those variables whose values come from user input — not those coming from module outputs.ex → vpc_name,cidr_block


Q.HOW TO DECIDE OUTPUTS ?
    Child module ouputs:
        .when another module needs it or root needs it .
        ex ->vpc_id , subnet_id is needed by ec2 module 

    Root module outputs:
        .display results after apply 

Q.Connecting Modules Together ?
Example:
module "vpc" {
  source = "./modules/vpc"
  cidr_block = var.vpc_cidr
}

module "ec2" {
  source = "./modules/ec2"

  vpc_id = module.vpc.vpc_id   # 🔥 connection happens here
}

🔁 Data Flow Here
VPC module → outputs vpc_id
        ↓
Root module → reads module.vpc.vpc_id
        ↓
Passes to EC2 module as input
