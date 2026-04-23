#VPC
resource "aws_vpc" "main" {
	cidr_block = "10.0.0.0/16"
	enable_dns_support = true
	enable_dns_hostnames = true

	tags = {
		Name = "MyVPC"
	}
}

/* Explaination

resource - used to create infrastructure in AWS

aws_vpc - resource type used to create a Virtual Private Cloud (private network)

main - name of the VPC resource (user-defined)

cidr_block = "10.0.0.0/16"
- defines the IP address range for the VPC
- 10.0.0.0 is the starting IP
- /16 means large network range (can create many subnets)

enable_dns_support = true
- enables DNS resolution inside the VPC
- allows instances to communicate using domain names

enable_dns_hostnames = true
- assigns DNS hostnames to resources like EC2
- useful for accessing instances using names instead of IP

tags - used to label and organize AWS resources

Name = "MyVPC"
- gives a readable name to the VPC in AWS console

*/


/* Importance

VPC = Network
Subnet = Small network
IGW = Internet access
Route Table = Traffic rules
EC2 = Server

*/