# Optional remote state configuration.
# Create the S3 bucket first, then uncomment and update this block.
# Do not use the same key for multiple environments.
#
# terraform {
#   backend "s3" {
#     bucket       = "REPLACE_WITH_YOUR_TERRAFORM_STATE_BUCKET"
#     key          = "terraform-nginx/development/terraform.tfstate"
#     region       = "us-east-1"
#     encrypt      = true
#     use_lockfile = true
#   }
# }
