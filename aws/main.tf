terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.2.0"
}

provider "aws" {
  region  = "ap-southeast-1"
}

resource "aws_instance" "app_server" {
  ami           = "ami-00d8fc944fb171e29"
  instance_type = "t3.micro"

  tags = {
    Name = "Terraform_Demo"
  }
}