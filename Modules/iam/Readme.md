**🚀IAM module for IAM Role , IAM Policy and INSTANCE PROFILE**

**📌 Overview:**

This module provisions IAM Role and Policy for EC2 instance that needs to:
    . Manage VPC resources (Public Subnet, Private Subnet, IGW, NAT,Route tables, Security Groups) 
    . Manage S3 bucket 
    . Manage Dynamodb Table (create,upadte,query)
    . Create EC2 Instance Profile , so that role can be attached to EC2 Instance

**🏗️ Architecture**

AWS Account
│
└── IAM Role: infra_role
    ├── Trusted Entity: ec2.amazonaws.com
    ├── IAM Policy: infra_policy
    │   ├── EC2 + VPC (region-restricted)
    │   ├── S3 Bucket (specific bucket only)
    │   └── DynamoDB Table (restricted access)
    └── Instance Profile: infra_profile
        └── Attached to EC2 Instances

**⚙️ Features:**

✅ EC2 assumes IAM role via Instance Profile
✅ Custom policy granting least privilege access:
EC2/VPC management (create/terminate instances, subnets, NAT, IGW, SGs)
S3 bucket object access (Get, Put, Delete)
DynamoDB table CRUD operations
✅ Region restriction for EC2/VPC operations
✅ Secure attachment via instance profile

**⚙️ Resources Created:**

    This module creates:
    1. aws_iam_role – Trusted by EC2 service
    2. aws_iam_policy – With EC2, VPC, S3, DynamoDB permissions
    3. aws_iam_role_policy_attachment – Attaches policy to role
    4. aws_iam_instance_profile – For EC2 to assume role
    . Use the instance profile when launching EC2 to allow AWS API access securely.
    . Region-restricted VPC operations prevent accidental resource creation in wrong regions.
    
**🧾 Inputs :**

    Name	                Description	                            Type	
1. iam_role_name	        Name of the IAM Role	                string	
2. iam_policy_name	        Name of the IAM Policy	                string	
3. region	                AWS region for EC2/VPC operations	    string	
4. bucket_name	            S3 bucket name that EC2 can access	    string	

**📤 Outputs:**

    Name	                    Description
1. iam_role_name                Name of IAM Role
2. iam_policy_name              Name of IAM Policy
3. instance_profile_name	    Name of the instance profile

**🔐 Security Best Practices:**

✅ Use least privilege: only grant actions EC2 actually needs
✅ Restrict S3 bucket access to a specific bucket
✅ Restrict EC2/VPC operations to a specific region
✅ Attach role via instance profile, not IAM user credentials
✅ Regularly review and rotate policies

**🧹 Destroying Resources**
terraform destroy
