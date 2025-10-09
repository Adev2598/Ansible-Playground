# Rocky Linux 9 AMI
data "aws_ami" "rocky_linux" {
  most_recent = true
  owners      = ["792107900819"] # RESF (Rocky Enterprise Software Foundation)

  filter {
    name   = "name"
    values = ["Rocky-9-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

# Ansible Control Server
resource "aws_instance" "ansible_control" {
  ami           = data.aws_ami.rocky_linux.id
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
  ami           = data.aws_ami.rocky_linux.id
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
  ami           = data.aws_ami.rocky_linux.id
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
  ami           = data.aws_ami.rocky_linux.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  key_name      = aws_key_pair.ansible_key.key_name

  tags = {
    Name = "web-server"
  }
}