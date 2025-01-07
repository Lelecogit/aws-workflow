output "instance_id" {
  value = aws_instance.workflow_test.id
}

output "public_ip" {
  value = aws_instance.workflow_test.public_ip
}