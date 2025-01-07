provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "terraform_automation_test" {
  ami           = "ami-01816d07b1128cd2d"
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform-Automation-Test"
  }
}