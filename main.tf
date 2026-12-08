resource "aws_instance" "web_server" {
  ami           = "ami-02254f23edf01d2b6"
  instance_type = "t2.medium"

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    echo "Hello, World!" > /var/www/html/index.html
    systemctl start httpd
    systemctl enable httpd
  EOF

  tags = {
    Name = "web-server"
  }
}
resource "aws_instance" "web_server1" {
  ami           = "ami-02254f23edf01d2b6"
  instance_type = "t2.medium"

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    echo "Hello, World!" > /var/www/html/index.html
    systemctl start httpd
    systemctl enable httpd
  EOF

  tags = {
    Name = "web-server1"
  }
}

