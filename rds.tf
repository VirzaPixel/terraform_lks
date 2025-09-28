resource "aws_db_instance" "default" {
  allocated_storage    = 10
  db_name              = "virza_db"
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  username             = "admin"
  password             = "admin12345"
  parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true

  vpc_security_group_ids = [aws_security_group.virza-sg.id]
  db_subnet_group_name = aws_db_subnet_group.virza_db_subnet_group.name

  publicly_accessible = true # public access

  tags = {
    Name = "virza-rds"
  }
}

# subnet group
resource "aws_db_subnet_group" "virza_db_subnet_group" {
  name       = "virza-db-subnet-group"
  subnet_ids = [aws_subnet.virza_public_subnet_1a.id, aws_subnet.virza_public_subnet_1b.id]

  tags = {
    Name = "virza-db-subnet-group"
  }
}