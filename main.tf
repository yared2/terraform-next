terraform {
  cloud {
    organization = "myorg-yared"

    workspaces {
      name = "next-dev"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "demo" {
  bucket = "next-demo-bucket-${random_id.suffix.hex}"

  tags = {
    Environment = "dev"
    Project     = "terraform-next"
  }
}


resource "random_id" "suffix" {
  byte_length = 2
}

output "bucket_name" {
  value = aws_s3_bucket.demo.bucket
}
