# ---------------- FETCH LATEST AMAZON LINUX AMI ----------------
data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# ---------------- FETCH EXISTING SECURITY GROUP ----------------
data "aws_security_group" "existing_sg" {
  filter {
    name   = "group-name"
    values = [var.sg_name]
  }
}

# ---------------- JENKINS ----------------
resource "aws_instance" "jenkins" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t3.micro"
  key_name               = var.key_name
  vpc_security_group_ids = [data.aws_security_group.existing_sg.id]

  root_block_device {
    volume_size = 10
  }

  tags = {
    Name = "Jenkins-Server"
  }
}

# ---------------- NEXUS ----------------
resource "aws_instance" "nexus" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "c7i-flex.large"
  key_name               = var.key_name
  vpc_security_group_ids = [data.aws_security_group.existing_sg.id]

  root_block_device {
    volume_size = 20
  }

  tags = {
    Name = "Nexus-Server"
  }
}

# ---------------- TOMCAT ----------------
resource "aws_instance" "tomcat" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "c7i-flex.large"
  key_name               = var.key_name
  vpc_security_group_ids = [data.aws_security_group.existing_sg.id]

  root_block_device {
    volume_size = 10
  }

  tags = {
    Name = "Tomcat-Server"
  }
}