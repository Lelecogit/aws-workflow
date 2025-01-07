output "instance_id" {
  value = aws_instance.terraform_automation_test.id
}

output "public_ip" {
  value = aws_instance.terraform_automation_test.public_ip
}