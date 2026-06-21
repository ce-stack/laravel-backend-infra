# Laravel Backend Infrastructure with Terraform

This project is a practical Terraform learning project for a Senior Backend Engineer.

It shows how to define and review AWS infrastructure needed by a Laravel backend service using Terraform.

The focus is not DevOps depth.

The focus is backend ownership.

## What this project covers

* Infrastructure as Code
* AWS Provider
* Terraform Resources
* Variables
* Outputs
* Modules
* Plan / Apply workflow
* State and Remote State basics
* AWS resources used by backend services
* IAM Least Privilege
* Dev / Staging / Production configuration
* Laravel environment mapping

## Architecture

This project provisions infrastructure for a Laravel backend service.

The service needs:

* S3 for file uploads
* SQS for background jobs
* RDS MySQL for database storage
* Redis for cache and sessions
* IAM Role and Policy for limited access
* CloudWatch Log Group for application logs

## Project structure

```text
laravel-backend-infra/
│
├── provider.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── backend.tf
├── terraform.tfvars.example
├── laravel.env.example
│
├── environments/
│   ├── dev.tfvars.example
│   ├── staging.tfvars.example
│   └── production.tfvars.example
│
└── modules/
    └── sqs/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Main Terraform concepts used

### 1. Infrastructure as Code

The infrastructure is described in Terraform files instead of being created manually from the AWS Console.

### 2. Provider

The AWS Provider allows Terraform to communicate with AWS.

### 3. Resource

Each real AWS component is represented as a Terraform resource.

Examples:

* S3 Bucket
* SQS Queue
* RDS MySQL
* Redis
* IAM Role
* CloudWatch Log Group

### 4. Variables

Variables make the same Terraform code reusable across different environments.

Examples:

* project_name
* environment
* aws_region
* db_instance_class
* redis_node_type

### 5. Outputs

Outputs expose useful values after infrastructure creation.

Examples:

* S3 bucket name
* SQS queue URL
* RDS endpoint
* Redis endpoint
* CloudWatch log group name

### 6. Modules

The SQS queue is created through a Terraform module.

This keeps the code organized and reusable.

### 7. Plan / Apply

The safe Terraform workflow is:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

In this project, `terraform plan` is used to understand what Terraform will create before applying changes.

### 8. State / Remote State

Terraform state tracks the real infrastructure managed by Terraform.

Remote State should be used in team environments.

The `backend.tf` file contains a commented example for S3 Remote State.

## AWS resources included

| Resource   | Purpose                            |
| ---------- | ---------------------------------- |
| S3         | File uploads                       |
| SQS        | Laravel queues and background jobs |
| RDS MySQL  | Application database               |
| Redis      | Cache and sessions                 |
| IAM        | Limited permissions                |
| CloudWatch | Logs and monitoring                |

## Laravel environment mapping

Terraform outputs can be mapped to Laravel `.env` values.

Example:

```env
QUEUE_CONNECTION=sqs
SQS_QUEUE=<terraform output jobs_queue_url>

DB_CONNECTION=mysql
DB_HOST=<terraform output db_endpoint>
DB_PORT=<terraform output db_port>

REDIS_HOST=<terraform output redis_endpoint>
REDIS_PORT=<terraform output redis_port>

AWS_BUCKET=<terraform output uploads_bucket_name>
CLOUDWATCH_LOG_GROUP=<terraform output cloudwatch_log_group_name>
```

## Running the project for learning

If you only want to inspect the Terraform plan without real AWS credentials, you can use mock credentials and disable refresh.

PowerShell:

```powershell
$env:AWS_ACCESS_KEY_ID="mock"
$env:AWS_SECRET_ACCESS_KEY="mock"
$env:AWS_EC2_METADATA_DISABLED="true"

terraform init
terraform fmt
terraform validate
terraform plan -var-file="environments/dev.tfvars" -refresh=false
```

Do not run `terraform apply` with mock credentials.

## Running with real AWS credentials

Configure AWS CLI first:

```bash
aws configure
```

Then run:

```bash
terraform init
terraform fmt
terraform validate
terraform plan -var-file="environments/dev.tfvars"
```

Apply only on a safe development environment after reviewing the plan.

```bash
terraform apply -var-file="environments/dev.tfvars"
```

## Production safety checklist

Before applying any Terraform change, check the plan carefully.

Danger signs:

* `-` means Terraform will delete a resource
* `-/+` means Terraform will replace a resource
* Changes to RDS can affect the database
* Changes to Redis can affect cache and sessions
* Changes to IAM can break application permissions
* Changes to S3 can affect uploaded files
* Production plans must be reviewed carefully before apply

## What this project proves

This project shows that a backend engineer can understand the infrastructure around the service.

It proves practical knowledge of:

* How Laravel depends on AWS resources
* How Terraform defines backend infrastructure
* How to read a Terraform plan
* How to separate environments
* How to expose infrastructure values to the application
* How to avoid broad IAM permissions