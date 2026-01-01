terraform {
  cloud{
    organization = "jonahharrison"

    workspaces {
      name = "ElasticRoute"
    }
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }
  }
}
provider "aws" {
    region = "us-west-1"
  
}

resource "aws_vpc" "Jona-VPC" {
    cidr_block = "20.4.0.0/16"
    tags = {
      Name="Jonah-VPC"
    }
  
}
