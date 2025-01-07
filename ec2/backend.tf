terraform {
    backend "s3"{
        bucket = "byma-iac-tfstate"
        key = "workflow/ec2"
        region = "us-east-1"
        dynamodb_table = "terraform_lock"
    }
}