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



/* Explaination

->
resource - used to create infrastructure in AWS

  aws_security_group - defines a security group (firewall for EC2)

  allow_ssh - name of the security group (user-defined)

->
name - actual name of the security group in AWS console

-> vpc_id = aws_vpc.main.id
- attaches this security group to a specific VPC
- security group must belong to a VPC

->
ingress - inbound rules (incoming traffic to EC2)

description - explains purpose of this rule

from_port & to_port - defines port range
    22 = SSH port (used to connect EC2)

protocol - network protocol used
    tcp is used for SSH, HTTP, HTTPS

cidr_blocks - defines who can access
    0.0.0.0/0 = anyone from internet (public access)

->
egress - outbound rules (traffic going out from EC2)

description - allows all outgoing traffic from EC2

from_port & to_port - defines port range
    0 to 0 with protocol -1 means all ports are allowed

protocol - network protocol used
    -1 means all protocols (TCP, UDP, ICMP)

cidr_blocks - defines who can access
    allows connection to anywhere (full internet access)

*/