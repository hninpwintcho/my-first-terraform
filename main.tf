# Configure the AWS Provider
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.16.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-7"
  # Configuration options
}

# Create an S3 bucket
resource "aws_s3_bucket" "my_first_bucket" {
  bucket = "my-terraform-learning-bucket-4568"

  tags = {
    Name        = "My First Bucket"
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}

resource "aws_s3_bucket" "bucket_one" {
  bucket = "my-first-practice-bucket-4568"

  tags = {
    Name        = "Bucket One"
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }

}

resource "aws_s3_bucket" "bucket_two" {
  bucket = "my-second-practice-bucket-4568"

  tags = {
    Name        = "Bucket Two"
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}
