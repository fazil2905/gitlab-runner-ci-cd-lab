########################################
# Provider
########################################

provider "aws" {
  region = "ap-south-1"
}

########################################
# Security Group
########################################

resource "aws_security_group" "runner_sg" {
  name = "gitlab-runner-sg"

  # SSH
  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTP
  ingress {
    description = "HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound
  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

########################################
# IAM Role
########################################

resource "aws_iam_role" "runner_role" {
  name = "gitlab-runner-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

########################################
# Attach Policy
########################################

resource "aws_iam_role_policy_attachment" "runner_attach" {
  role       = aws_iam_role.runner_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

########################################
# Instance Profile
########################################

resource "aws_iam_instance_profile" "runner_profile" {
  name = "gitlab-runner-profile"
  role = aws_iam_role.runner_role.name
}

########################################
# EC2 Instance
########################################

resource "aws_instance" "gitlab_runner" {
  ami                    = "ami-019715e0d74f695be"
  instance_type          = "t3.small"
  key_name               = "gitlab-runner-key"
  vpc_security_group_ids = [aws_security_group.runner_sg.id]
  iam_instance_profile   = aws_iam_instance_profile.runner_profile.name

  tags = {
    Name        = "gitlab-runner-lab"
    Environment = "Lab"
    Owner       = "fazil"
  }
}
