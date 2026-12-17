# Terraform AWS Nginx Web Server Project

A reusable Terraform project that creates a VPC, public subnet, Internet Gateway,
route table, security group, and Amazon Linux 2023 EC2 instance running Nginx.
The HTML page is rendered from a Terraform template.

## Prerequisites

- Terraform CLI 1.5+
- AWS CLI configured with credentials (`aws configure` or an IAM role)
- AWS permissions to create VPC, subnet, route table, Internet Gateway,
  security group, and EC2 resources
- Your public IPv4 address in CIDR notation (example: `198.51.100.25/32`)

Never commit AWS access keys or secrets to Git.

## Before deployment

1. Open the selected environment's `terraform.tfvars`.
2. Replace `REPLACE_WITH_YOUR_PUBLIC_IP/32` with your actual public IPv4 address
   followed by `/32`. This limits SSH access to your IP.
3. Confirm the AWS region and availability zone are valid for your account.

## Deploy development

```bash
cd environments/development
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

After apply, Terraform prints `website_url`. Open that HTTP URL in a browser.
It may take 1-3 minutes for EC2 user data to finish installing Nginx.

## Deploy staging or production

Run the same commands from `environments/staging` or `environments/production`.
Each environment has separate CIDR ranges and its own Terraform state in the
local working directory.

## Scripts

From the project root:

```bash
chmod +x scripts/*.sh
./scripts/init.sh development
./scripts/teardown.sh development
```

The init script initializes, formats, validates and creates a saved plan.
Review the plan and apply it with `terraform apply tfplan`.

## Remote state

Each environment contains a commented S3 backend example. Create the S3 bucket
before enabling it, configure a unique key per environment, then uncomment the
backend block and run `terraform init -migrate-state`. Enable bucket versioning
and block public access on the state bucket. Terraform state can contain
sensitive values.

## Security notes

- HTTP port 80 is public so visitors can reach the website.
- SSH port 22 is restricted by `admin_cidr`; do not set it to `0.0.0.0/0`.
- This is a learning/demo single-instance design, not a highly available
  production web architecture. For production, consider an ALB, private
  application subnets, autoscaling, HTTPS/ACM, monitoring, backups and stronger
  access controls.
- `terraform destroy` removes the resources managed by the selected environment.
