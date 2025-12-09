# create an EC2 instance
# cloud provider is AWS
 
provider "aws" {
    # use Ireland region
    region = "eu-west-1"
}
 
# Get default VPC (needed for the security group)
data "aws_vpc" "default" {
  default = true
}

 
# Security Group
# Name: tech515-mohammed-tf-allow-port-22-3000-80
resource "aws_security_group" "app_sg" {
  name        = "tech515-mohammed-tf-allow-port-22-3000-80"
  description = "Allow SSH from my IP, and 3000/80 from anywhere"
  vpc_id      = data.aws_vpc.default.id

  # Allow SSH (22) from YOUR IP ONLY
  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["147.148.100.98/32"] 
  }

  # Allow port 3000 from anywhere
  ingress {
    description = "App port 3000 from anywhere"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow port 80 from anywhere
  ingress {
    description = "HTTP port 80 from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "tech515-mohammed-tf-allow-port-22-3000-80"
  }
}

# EC2 instance
resource "aws_instance" "app_instance" {
  # Ubuntu 22.04 LTS AMI
  ami           = "ami-0c1c30571d2dae5c9"
  instance_type = "t3.micro"

  # Attach your key pair
  key_name = "tech515-mohammed-aws"

  # Use the security group created above
  vpc_security_group_ids = [
    aws_security_group.app_sg.id
  ]

  associate_public_ip_address = true

  tags = {
    Name = "tech515-mohammed-tf-first-instance"
  }
}