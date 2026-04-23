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

/* Explanation

resource - used to create infrastructure in AWS

aws_route_table - resource type used to create a route table

public_rt - name of the route table (user-defined)

vpc_id = aws_vpc.main.id
- attaches this route table to the specified VPC
- all routing rules will apply inside this VPC

tags - used to label and organize resources

Name = "PublicRouteTable"
- gives a readable name to the route table in AWS console


aws_route - resource used to define routing rule inside route table

internet_access - name of the route (user-defined)

route_table_id = aws_route_table.public_rt.id
- specifies which route table this rule belongs to

destination_cidr_block = "0.0.0.0/0"
- means all traffic (internet traffic)

gateway_id = aws_internet_gateway.igw.id
- sends all traffic to the Internet Gateway
- enables internet access


aws_route_table_association - connects route table to subnet

public_assoc - name of association (user-defined)

subnet_id = aws_subnet.public_subnet.id
- specifies which subnet to attach

route_table_id = aws_route_table.public_rt.id
- specifies which route table to use

- after association, subnet will follow this route table rules

*/