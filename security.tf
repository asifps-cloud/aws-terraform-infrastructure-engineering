#Application Security Group
resource "aws_security_group" "app_sg" {
  name        = "engineering-app-sg"
  description = "Security group for engineering application"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "engineering-app-sg"
  }
}

#Database  Security Group
resource "aws_security_group" "db_sg" {
  name        = "engineering-db-sg"
  description = "Security group for engineering database"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "engineering-db-sg"
  }
}

#Allow Corporate users to access the application
resource "aws_vpc_security_group_ingress_rule" "app_https" {
  security_group_id = aws_security_group.app_sg.id

  cidr_ipv4   = "192.168.10.0/24"
  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
}

#Allow application servers to access MySQL DB
resource "aws_vpc_security_group_ingress_rule" "db_mysql" {
  security_group_id = aws_security_group.db_sg.id

  referenced_security_group_id = aws_security_group.app_sg.id

  from_port   = 3306
  to_port     = 3306
  ip_protocol = "tcp"
}

#Allow application server to initiate MySQL connections (Outbound rule)
resource "aws_vpc_security_group_egress_rule" "app_to_db" {
  security_group_id = aws_security_group.app_sg.id

  referenced_security_group_id = aws_security_group.db_sg.id

  from_port   = 3306
  to_port     = 3306
  ip_protocol = "tcp"
}

