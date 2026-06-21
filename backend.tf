# needreal AWS credentials and a real S3 state bucket.
#
# terraform {
#   backend "s3" {
#     bucket  = "my-company-terraform-state"
#     key     = "laravel-orders/dev/terraform.tfstate"
#     region  = "eu-central-1"
#     encrypt = true
#   }
# }