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

/* Explaination

resource - used to create infrastructure in AWS

aws_subnet - resource type used to create a subnet (small network inside VPC)

public_subnet - name of the subnet (user-defined)

vpc_id = aws_vpc.main.id
- connects this subnet to the VPC created earlier
- subnet must always belong to a VPC

cidr_block = "10.0.0.0/24"
- defines IP address range for this subnet
- /24 means smaller network (256 IP addresses)
- must be inside VPC range (10.0.0.0/16)

map_public_ip_on_launch = true
- automatically assigns a public IP to EC2 instances launched in this subnet
- makes this subnet a public subnet
- allows EC2 to connect to internet

availability_zone = "ap-south-1a"
- specifies the Availability Zone (data center in Mumbai region)
- subnet is created in this specific zone

tags - used to label and manage resources

Name = "PublicSubnet"
- gives a readable name to subnet in AWS console

*/