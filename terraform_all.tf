#Define aws Provider
provider "aws" {
	region = "ap-south-1"	#aws region where resource will be created
}

#VPC
resource "aws_vpc" "main" {
	cidr_block = "10.0.0.0/16"
	enable_dns_support = true
	enable_dns_hostnames = true

	tags = {
		Name = "MyVPC"
	}
}

#Subnet
resource "aws_subnet" "public_subnet" {
	vpc_id = aws_vpc.main.id
	cidr_block = "10.0.0.0/24"
    	map_public_ip_on_launch = true
	availability_zone = "ap-south-1a"
	
	tags = {
		Name = "PublicSubnet"
	}
}

#Internet Gateway
resource "aws_internet_gateway" "igw" {
	vpc_id = aws_vpc.main.id

	tags = {
		Name = "MyIGW"
	}
}

#Route Table
resource "aws_route_table" "public_rt" {
	vpc_id = aws_vpc.main.id

	tags = {
		Name = "PublicRouteTable"
	}
}

resource "aws_route" "internet_access" {
	route_table_id = aws_route_table.public_rt.id
	destination_cidr_block = "0.0.0.0/0"
	gateway_id = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_assoc" {
	subnet_id = aws_subnet.public_subnet.id
	route_table_id = aws_route_table.public_rt.id
}

resource "aws_security_group" "allow_ssh" {
	name = "allow_ssh"
	vpc_id = aws_vpc.main.id
	
	ingress {
		description = "SSH access"
		from_port = 22
		to_port = 22
		protocol = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
	}

	egress {
		description = "Allow all traffic"
		from_port = 0
		to_port = 0
		protocol = "-1"
		cidr_blocks = ["0.0.0.0/0"]
	}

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
	subnet_id = aws_subnet.public_subnet.id

	#Security Group
	vpc_security_group_ids = [aws_security_group.allow_ssh.id]
	
	
	tags = {
		Name = "Terraform-EC2"
	}
}

#RDS
resource "aws_db_instance" "mydb" {
	
	allocated_storage = 20
	engine = "mysql"
	instance_class = "db.t3.micro"
	db_name = "mydatabase"
	username = "admin"
	password = "admin123"
	
	publicly_accessible = true
	skip_final_snapshot = true
	
	tags = {
		Name = "MyRDS"
	}
}
