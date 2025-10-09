# Create AWS key pair using existing public key
resource "aws_key_pair" "ansible_key" {
  key_name   = "ansible-key"
  public_key = file("${path.module}/keys/terraform_key_aws.pub")
}

# Output public IPs
output "ansible_control_ip" {
  value = aws_instance.ansible_control.public_ip
}

output "oracle_server_ip" {
  value = aws_instance.oracle_server.public_ip
}

output "app_server_ip" {
  value = aws_instance.app_server.public_ip
}

output "web_server_ip" {
  value = aws_instance.web_server.public_ip
}