#Define aws Provider
provider "aws" {
	region = "ap-south-1"	#aws region where resource will be created
}


resource "aws_security_group" "web_sg" {
	name = "web_sg"

	ingress {
		description = "Allow HTTP"
		from_port = 80
		to_port = 80
		protocol = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
	}

	ingress {
		description = "Allow SSH"
		from_port = 22
		to_port = 22
		protocol = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
	}

	egress {
		from_port = 0
		to_port = 0
		protocol = -1
		cidr_blocks = ["0.0.0.0/0"]
	}
}

resource "aws_instance" "web_server" {
	ami = "ami-0f559c3642608c138"
	instance_type = "t3.micro"
	key_name = "WebServer"
	
	vpc_security_group_ids = [aws_security_group.web_sg.id]

	user_data = <<-EOF
		#!/bin/bash
		yum update -y
		yum install -y httpd git
		systemctl start httpd
		systemctl enable httpd

		cd /var/www/html
		
		rm -rf *

		git clone https://github.com/siddhihirpara24/Git_Security.git .

	EOF

	tags = {
		Name = "Terraform-EC2"
	}
}