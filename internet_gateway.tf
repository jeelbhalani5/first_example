#Internet Gateway
resource "aws_internet_gateway" "igw" {
	vpc_id = aws_vpc.main.id

	tags = {
		Name = "MyIGW"
	}
}

/* Explanation

resource - used to create infrastructure in AWS

aws_internet_gateway - resource type used to create an Internet Gateway (IGW)

igw - name of the resource (user-defined)

vpc_id = aws_vpc.main.id
- attaches the Internet Gateway to the specified VPC
- without attaching to VPC, IGW cannot work

tags - used to label and manage AWS resources

Name = "MyIGW"
- gives a readable name to the Internet Gateway in AWS console

*/