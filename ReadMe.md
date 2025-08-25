# 🚀 Terraform + AWS EC2 Setup

This project provisions an **AWS EC2 instance** using **Terraform**.  
It uses the AWS CLI for credentials and Terraform for infrastructure as code.

---

## 📦 Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) installed  
- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) installed  
- An AWS account with IAM access keys

---

## 🔑 AWS CLI Configuration

Before running Terraform, configure your AWS credentials:

```bash
aws configure
You will be asked for:

AWS Access Key ID

AWS Secret Access Key

Default region name → e.g. us-east-1

Default output format → leave blank or json

The credentials will be stored in ~/.aws/credentials.


🛠 Terraform Commands
1. Initialize Terraform

Download required providers (AWS in this case):

terraform init

2. Validate the configuration

Check for syntax errors:

terraform validate

3. Preview the plan

See what Terraform will create:

terraform plan

4. Apply the changes

Provision the resources on AWS:

terraform apply


Type yes to confirm.

5. Destroy the resources

Tear down everything created by Terraform:

terraform destroy





🖥 Example EC2 Instance

This config creates:

t3.micro instance in us-east-1

Using AMI → ami-00ca32bbc84273381

Tagged as → MyFirstTerraformInstance


📂 Project Files

main.tf → Terraform configuration (provider + EC2 instance)

.gitignore → Excludes sensitive files like state & tfvars

terraform.tfstate → DO NOT COMMIT – contains resource state

terraform.tfstate.backup → State backup



⚡ Quick Notes

Always run terraform plan before apply.

Don’t commit terraform.tfstate or *.tfvars to GitHub.

Use IAM roles or environment variables instead of hardcoding credentials.