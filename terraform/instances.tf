# Use Amazon Linux 2 AMI instead of Rocky Linux as it's available in all regions
data "aws_ami" "linux_ami" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Ansible Control Server
resource "aws_instance" "ansible_control" {
  ami           = data.aws_ami.linux_ami.id
  instance_type = "t3.micro"  # Free tier eligible
  subnet_id     = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  key_name      = aws_key_pair.ansible_key.key_name

  tags = {
    Name = "ansible-control"
  }
}

# Oracle Server
resource "aws_instance" "oracle_server" {
  ami           = data.aws_ami.linux_ami.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  key_name      = aws_key_pair.ansible_key.key_name

  tags = {
    Name = "oracle-server"
  }
}

# App Server
resource "aws_instance" "app_server" {
  ami           = data.aws_ami.linux_ami.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  key_name      = aws_key_pair.ansible_key.key_name

  tags = {
    Name = "app-server"
  }
}

# Web Server
resource "aws_instance" "web_server" {
  ami           = data.aws_ami.linux_ami.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  key_name      = aws_key_pair.ansible_key.key_name

  tags = {
    Name = "web-server"
  }
}