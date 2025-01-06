provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "terraform_automation_test {
  ami           = "ami-01816d07b1128cd2d"
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform-Automation-Test"
  }
}

output "instance_id" {
  value = aws_instance.example.id
}

output "public_ip" {
  value = aws_instance.example.public_ip
}