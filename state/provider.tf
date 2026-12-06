terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.98.0"
    }
  }

  backend "s3" {
    bucket       = "84s-remote-state" #here give s3 bucket name what we created name in s3 bucket from AWS Console
    key          = "remote-state-demo"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true #enable s3 native locking   #we can use locking also in s3 without using DynamoDB
    #dynamodb_table = "84s-remote-state"    #here give table name of DynamoDB we created name in dynamodb from AWS Console
  }
}

provider "aws" {
  # configuration options
}

#if you run "terraform init" command in gitbash and in vs code at provider.tf file if you change any code or write any code, you should run again "terraform init -reconfigure" command.n