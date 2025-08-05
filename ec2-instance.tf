resource "aws_instance" "samendez_webserver" {
  ami             = "ami-01f23391a59163da9" # Ubuntu 18.04 LTS (Bionic Beaver) AMI (replace with your preferred AMI)
  instance_type   = "t2.micro"
  subnet_id       = aws_subnet.samendez_public_subnet[0].id # Select the first public subnet for the instance
  security_groups = [aws_security_group.ssh.id,aws_security_group.dns.id,aws_security_group.http.id]
  key_name        = data.aws_key_pair.selected_key_pair.key_name
  user_data       = <<-EOF
    #!/bin/bash
      sudo apt-get update
      sudo apt-get install -y apache2
      sudo echo 'Welcome to Samendez Space' > /var/www/html/index.html
      sudo systemctl start apache2
      sudo systemctl enable apache2
  EOF
}