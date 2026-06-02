# Store Terraform state in S3 bucket (remote backend)
# terraform {
#   backend "s3" {
#     bucket = "amzn-uniq-100526"        # S3 bucket name
#     key    = "terraform/state.tfstate" # State file path in bucket
#     region = "us-east-1"               # AWS region
#   }
# }
