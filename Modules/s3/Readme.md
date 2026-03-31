**🚀 Terraform S3 Module and DYNAMODB TABLE**

**📌 Overview**
This Terraform configuration provisions:

. S3 Bucket (Stores Terraform State file remotely)
. Dynamodb Table (Used for locking of State file)

**🏗️ Architecture**

AWS Account
│
├── S3 Bucket (Remote Backend)
│       |-> Enable Versioning
│       |-> Encryption Enabled
│       |-> State file Lock
|       
└── DynamoDB Table (State file Locking)
        |-> Hash_key = LockID (DynamoDB Primary key)
        |-> Prevents simultaneous read/write to State file 
        
📥 **Input Variables :**

        Variable	                        Type              Description
    1. bucket_name	                        String            Name of Bucket(used for tagging)
    2. dyamodb_table_name	                String            Name of dynamodb_table(used for tagging)
    3. versioning	                        Boolean           Enables versioning of state file
    4. encryption at s3 level(optional)     Boolean           Encryption can be enabled for s3 bucket                    
    5. encryption in Terraform backend	    Boolean           Ensures state file is encrypted
    6. force_destroy(optional)              Boolean           Allows Bucket deletion if it's not empty
    7. key in Terraform backend             String            Path to State file inside bucket

**📤 Outputs:**

        Output	                            Type                 Description
    1. bucket_name	                        String            Name of Bucket(used for tagging)
    2. dyamodb_table_name	                String            Name of dynamodb_table(used for tagging)
         

**🔐 Security Best Practices:**

    . Enable encryption: prevent state exposure
    . Enable versioning: protects against accidental deletion
    . Restrict S3 bucket access: only allow Terraform users/roles
    . DynamoDB table: prevents concurrent state writes

**🧹 Destroying Resources**
terraform destroy

⚠️ Use force_destroy = true if S3 bucket contains state files you want to remove

**⚠️ Notes:**
    . The S3 bucket must be created before configuring backend
    . DynamoDB table must exist before enabling locking
    . S3 Bucket name is Globally unique
    . S3 Bucket can't be deleted until it's objects are deleted