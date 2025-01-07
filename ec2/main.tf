resource "aws_instance" "workflow_test" {
  ami           = "ami-01816d07b1128cd2d"
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform-Automation-Test"
  }
}