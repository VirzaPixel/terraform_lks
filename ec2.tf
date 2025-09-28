resource "aws_instance" "virza_ec2" {
  ami           = "ami-08982f1c5bf93d976" # amazon linux
  instance_type = "t3.micro"
  key_name      = "vockey"
  subnet_id     = aws_subnet.virza_public_subnet_1a.id
  associate_public_ip_address   = true # auto assign public ip
  vpc_security_group_ids        = [aws_security_group.virza-sg.id]

  user_data = <<-EOF
    #!/bin/bash
    # Update system
    sudo yum update -y

    # Install Apache (httpd)
    sudo yum install -y httpd

    # Buat halaman index
    echo "Hello from $(hostname)" | sudo tee /var/www/html/index.html

    # Start service httpd
    sudo systemctl start httpd
    sudo systemctl enable httpd
  EOF

  tags = {
    Name = "virza-ec2"
  }
}