#Define aws Provider
provider "aws" {
	region = "ap-south-1"	#aws region where resource will be created
}

#create EC2 instance
resource "aws_instance" "my_server" {
	
	# creates 3 EC2 instances
	#count = 3

	#AMI ID = operating system image
	ami = "ami-0f559c3642608c138"

	#Instance Size (free tier eligible)
	instance_type = "t3.micro"

	#Your key name
	key_name = "WebServer"
	
	#Subnet Id
	#subnet_id = aws_subnet.public_subnet.id

	#Security Group
	vpc_security_group_ids = [aws_security_group.allow_ssh.id]
	
	user_data = <<-EOF
		#!/bin/bash
		#update packages
		yum update -y
	
		#install apache web server
		yum install httpd -y
	
		#start apache server
		systemctl start httpd

		#enable apache on boot
		systemctl enable httpd

		#create simple webpage
		echo "<h1>Terraform Web Server</h1>" >/var/www/html/index.html
	EOF

	tags = {
		Name = "Terraform-EC2"
	}
}

/* Short Explaination

provider - defines which cloud provider (AWS)

resource - used to create infrastructure (like EC2)

aws_instance - type of resource (EC2 virtual server)

my_server - name of the resource

ami - operating system image

instance_type - size of server (CPU + RAM)

key_name - used for SSH login

subnet_id - specifies in which subnet EC2 will be launched

vpc_security_group_ids - attaches security group to control access (firewall rules)

tags - used to name and organize resources

*/



/*Explaination

1. Provider Block
provider = Tells Terraform: “Which cloud to use”
aws = You are using AWS (Amazon Cloud)
region = Location where resources will be created
ap-south-1 = Mumbai region in Amazon Web Services
Meaning = Create resources in AWS Mumbai region


2. Resource Block
resource = Tells Terraform: “Create something”
aws_instance = instance type : EC2 Virtual Machine
my_server = Name given by you (can be anything)
Meaning = Create an EC2 server named my_server

ami = Amazon Machine Image
It is the OS of your server
Meaning = Use this OS image to create the server

instance_type = Defines server size (CPU + RAM)
t3.micro = small + free tier
Meaning = Create a small, low-cost server

key_name = WebServer
Used for login (SSH access)
Meaning = Use this key to connect to the server securely

-> subnet_id = aws_subnet.public_subnet.id
- specifies in which subnet EC2 will be launched
- here EC2 is launched inside public subnet

-> vpc_security_group_ids = [aws_security_group.allow_ssh.id]
- attaches security group to EC2
- controls inbound and outbound traffic (firewall)
- allows SSH access as defined earlier

tags = labels for your resource (Identify instance)
Meaning = Give name Terraform-EC2 to this instance


*/