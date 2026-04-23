#Define aws Provider
provider "aws" {
	region = "ap-south-1"	#aws region where resource will be created
}

resource "aws_iam_user" "user1" {
	name = "dev-user"
}

resource "aws_iam_user_login_profile" "user1_login" {
	user = aws_iam_user.user1.name
	#password = "Admin@123"
	
	password_reset_required = true
}

resource "aws_iam_access_key" "user1_key" {
	user = aws_iam_user.user1.name
}

resource "aws_iam_user_policy_attachment" "attach_policy" {
	user = aws_iam_user.user1.name
	policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}