resource "aws_instance" "portfolio" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name

  subnet_id = "subnet-053904438f49e2cf0"

  vpc_security_group_ids = [aws_security_group.portfolio_sg.id]

  tags = {
    Name = "my-portfolio"
  }

user_data = <<-EOF
#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd
EOF
}

resource "aws_eip" "portfolio_eip" {
  instance = aws_instance.portfolio.id
  domain   = "vpc"

  tags = {
    Name = "portfolio-eip"
  }
}