#Define aws Provider

provider "aws" {
	region = "ap-south-1"	#aws region where resource will be created
}

#create S3 bucket
resource "aws_s3_bucket" "my_bucket_first" {
	
	bucket = "my-terraform-bucket-2475"

	tags = {
		Name = "MyBucket"
	}
}


# Upload Image to S3
resource "aws_s3_object" "image_upload" {

	bucket = aws_s3_bucket.my_bucket_first.id

	key = "bird.jpg"
	source = "bird.jpg"
	
	etag = filemd5("bird.jpg")
}


/* Explaination

provider - defines which cloud provider is used (AWS)

region - specifies the AWS region where resources will be created (ap-south-1 = Mumbai)

resource - used to create infrastructure in AWS

aws_s3_bucket - resource type used to create an S3 bucket

my_bucket_first - name of the bucket resource (user-defined)

bucket - actual name of the S3 bucket (must be globally unique)

tags - used to label and manage resources

Name = "MyBucket" - friendly name assigned to the bucket

aws_s3_object - resource type used to upload files to S3

image_upload - name of the object resource (user-defined)

bucket = aws_s3_bucket.my_bucket_first.id 
- links the object to the created S3 bucket using its ID

key = "bird.jpg" 
- name of the file as stored inside the S3 bucket

source = "bird.jpg" 
- path of the file from your local system

etag = filemd5("bird.jpg") 
- generates a hash of the file to detect changes and re-upload if modified

*/