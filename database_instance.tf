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

/* Explanation

resource - used to create infrastructure in AWS

aws_db_instance - resource type used to create a database instance (RDS)

mydb - name of the database resource (user-defined)


allocated_storage = 20
- defines storage size in GB for the database
- here 20 GB is allocated


engine = "mysql"
- specifies database type
- here MySQL database is used


instance_class = "db.t3.micro"
- defines size of database server (CPU + RAM)
- db.t3.micro is free-tier eligible


db_name = "mydatabase"
- name of the database created inside RDS


username = "admin"
- master username to access database


password = "admin123"
- password for database login


publicly_accessible = true
- allows database to be accessed from internet
- used for testing purpose


skip_final_snapshot = true
- when database is deleted, no backup snapshot is created
- useful for quick deletion (not recommended for production)


tags - used to label and organize resources

Name = "MyRDS"
- gives a readable name to the database instance

*/