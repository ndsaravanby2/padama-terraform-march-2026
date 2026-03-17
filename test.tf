terraform {
  required_version = "~> 1.0"
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

}

provider "aws" {
  profile = "default"
  region = "us-east-1"
}

resource "aws_instance" "nds-cloud-github" {
  ami = "ami-0532be01f26a3de55"
  region = "us-east-1"
  instance_type = "t2.micro"
}