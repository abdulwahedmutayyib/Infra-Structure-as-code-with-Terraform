

#intiated the provider
provider "aws" {
  region = var.region
  access_key = var.access_key
  secret_key = var.secret_key
}
#Creating VPC
resource "aws_vpc" "production_vpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name="Production VPC"
  }

}
# Creating Internet gateway
resource "aws_internet_gateway" "igw"  {
vpc_id= aws_vpc.production_vpc.id
  
}
# creating an Elastic IP for connecting internet to aws instance running in a vpc but no one can connect them from outside
resource "aws_eip" "nat-eip" {
  depends_on =[aws_internet_gateway.igw]
  

}
#Creating NAT Gateway
resource "aws_nat_gateway" "aws_nat_gw"{
  allocation_id = aws_eip.nat-eip.id
  subnet_id = aws_subnet.public_subnet1.id
  tags = {
     Name="NAT_Gateway"
  }
}


#Creating the public table route
resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.production_vpc.id
  route{
    cidr_block = var.all_cidr
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name="Public route"}
    }
  
  

#Creating Private route Table
 resource "aws_route_table" "private_route_table" {
  vpc_id = aws_vpc.production_vpc.id
  route{
    cidr_block = var.all_cidr
    nat_gateway_id = aws_nat_gateway.aws_nat_gw.id
  }
  tags = {
    Name="Private route"
    }
 }
  
    resource "aws_subnet" "public_subnet1" {
      vpc_id = aws_vpc.production_vpc.id
      availability_zone = var.availability_zone
      cidr_block =var.public_subnet1_cidr
      map_public_ip_on_launch = true
      tags ={
        Name="public_subnet1"
      }

      
    }
    resource "aws_subnet" "public_subnet2" {
      vpc_id = aws_vpc.production_vpc.id
      availability_zone = var.availability_zone_2
      cidr_block =var.public_subnet2_cidr
      map_public_ip_on_launch = true
      tags ={
        Name="public_subnet2"}

    }
    #Creating Private Subnet

    resource "aws_subnet" "private_subnet" {
      vpc_id = aws_vpc.production_vpc.id
      availability_zone = var.availability_zone
      cidr_block =var.private_subnet
      map_public_ip_on_launch = false
      tags ={
        Name="private"}

    }
#Creating ROute table associations 
resource "aws_route_table_association" "public_association"{
  subnet_id = aws_subnet.public_subnet1.id
  route_table_id = aws_route_table.public_route_table.id
  

  
}
#Creating ROute table associations 
resource "aws_route_table_association" "public_association2"{
  subnet_id = aws_subnet.public_subnet2.id
  route_table_id = aws_route_table.public_route_table.id
  

  
}
#Creating ROute table associations 
resource "aws_route_table_association" "private_assoction2"{
  subnet_id = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_route_table.id
  
}
# Attach the custom NACL to the public subnets
resource "aws_network_acl_association" "public_subnet1_nacl_assoc" {
  subnet_id = aws_subnet.public_subnet1.id
  network_acl_id = aws_network_acl.nacl.id
}

resource "aws_network_acl_association" "public_subnet2_nacl_assoc" {
  subnet_id = aws_subnet.public_subnet2.id
  network_acl_id = aws_network_acl.nacl.id
}


#creating Security group for jenkins
resource "aws_security_group" "jenkins_Sg"{
  name= "jenkins_Sg"
  description = "allowing vpc to access 8080 port for jenkins and port 22 to acces it through ssh"
vpc_id = aws_vpc.production_vpc.id
ingress{
  description = "Jenkins"
  from_port = var.jenkins_port
  to_port = var.jenkins_port
   protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  
}
ingress{
  description = "SSH"
  from_port = var.ssh_port
  to_port = var.ssh_port
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]

}
  
  egress{
  from_port = 0
  to_port = 0
  protocol="-1"
  cidr_blocks =["0.0.0.0/0"]
  }
  ingress {
  description = "Allow ICMP ping"
  from_port   = -1
  to_port     = -1
  protocol    = "icmp"
  cidr_blocks = ["0.0.0.0/0"]
}
  tags = {
    Name="Jenkins SG"

  }
}
  #creating Security group for Sonarqube
resource "aws_security_group" "Sonarqube_Sg"{
  name= "Sonarqube_Sg"
  description = "allowing vpc to access 3000 port for sonarqube and port 22 to acces it through ssh"
vpc_id = aws_vpc.production_vpc.id
ingress{
  description = "Sonarqube"
  from_port = var.Sonarqube
  to_port = var.Sonarqube
   protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  
}
ingress{
  description = "SSH"
  from_port = var.ssh_port
  to_port = var.ssh_port
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]

}
  
  egress{
  from_port = 0
  to_port = 0
  protocol="-1"
  cidr_blocks =["0.0.0.0/0"]
  }
  tags = {
    Name="Sonarqube SG"

  }
}

  #creating Security group for Garfana 
resource "aws_security_group" "Garfana_Sg"{
  name= "Garfana_Sg"
  description = "allowing vpc to a port  and port 22 and 3000 for garfana to acces it through ssh"
vpc_id = aws_vpc.production_vpc.id
ingress{
  description = "Garfana"
  from_port = var.Garfana
  to_port = var.Garfana
   protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  
}
ingress{
  description = "SSH"
  from_port = var.ssh_port
  to_port = var.ssh_port
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]

}
  
  egress{
  from_port = 0
  to_port = 0
  protocol="-1"
  cidr_blocks =["0.0.0.0/0"]
  }
  tags = {
    Name="Garfana SG"

  }
}

#creating Security group for HTTP
resource "aws_security_group" "http_Sg"{
  name= "http_Sg"
  description = "allowing vpc to a port  and port 22 and 80 for http to acces it through ssh"
vpc_id = aws_vpc.production_vpc.id
ingress{
  description = "http"
  from_port = var.http
  to_port = var.http
   protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  
}
ingress{
  description = "SSH"
  from_port = var.ssh_port
  to_port = var.ssh_port
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]

}
  
  egress{
  from_port = 0
  to_port = 0
  protocol="-1"
  cidr_blocks =["0.0.0.0/0"]
  }
  tags = {
    Name="http SG"

  }
}

#creating Security group for Load-Balancer
resource "aws_security_group" "lb_sg"{
  name= "lb_Sg"
  description = "allowing vpc to a port  and port 22 and 80 for http to acces it through ssh"
vpc_id = aws_vpc.production_vpc.id
ingress{
  description = "lb"
  from_port = var.http
  to_port = var.http
   protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  
}
ingress{
  description = "SSH"
  from_port = var.ssh_port
  to_port = var.ssh_port
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]

}
  
  egress{
  from_port = 0
  to_port = 0
  protocol="-1"
  cidr_blocks =["0.0.0.0/0"]
  }
  tags = {
    Name="lb SG"

  }
}
#Creating the ACL
resource "aws_network_acl" "nacl" {
  vpc_id = aws_vpc.production_vpc.id

  
 
  ingress{
    protocol = "tcp"
    rule_no = "101"
    action = "allow"
    cidr_block = var.all_cidr
    from_port = var.ssh_port
    to_port = var.ssh_port


    
  }
  ingress{
    protocol = "tcp"
    rule_no = "102"
    action = "allow"
    cidr_block = var.all_cidr
    from_port = var.http
    to_port = var.http
    

    
  }
    ingress{
    protocol = "tcp"
    rule_no = "103"
    action = "allow"
    cidr_block = var.all_cidr
    from_port = var.jenkins_port
    to_port = var.jenkins_port
    

    
  }
  ingress{
    protocol = "tcp"
    rule_no = "104"
    action = "allow"
    cidr_block = var.all_cidr
    from_port = var.Sonarqube
    to_port = var.Sonarqube
    

    
  }
   ingress{
    protocol = "tcp"
    rule_no = "105"
    action = "allow"
    cidr_block = var.all_cidr
    from_port = var.Garfana
    to_port = var.Garfana

  }


  # SSH
  ingress {
    protocol   = "tcp"
    rule_no    = 101
    action     = "allow"
    cidr_block = var.all_cidr
    from_port  = var.ssh_port
    to_port    = var.ssh_port
  }

  # HTTP
  ingress {
    protocol   = "tcp"
    rule_no    = 102
    action     = "allow"
    cidr_block = var.all_cidr
    from_port  = var.http
    to_port    = var.http
  }

  # Jenkins
  ingress {
    protocol   = "tcp"
    rule_no    = 103
    action     = "allow"
    cidr_block = var.all_cidr
    from_port  = var.jenkins_port
    to_port    = var.jenkins_port
  }

  # Sonarqube
  ingress {
    protocol   = "tcp"
    rule_no    = 104
    action     = "allow"
    cidr_block = var.all_cidr
    from_port  = var.Sonarqube
    to_port    = var.Sonarqube
  }

  # Grafana
  ingress {
    protocol   = "tcp"
    rule_no    = 105
    action     = "allow"
    cidr_block = var.all_cidr
    from_port  = var.Garfana
    to_port    = var.Garfana
  }

  # Ephemeral ports
  ingress {
    protocol   = "tcp"
    rule_no    = 106
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 1024
    to_port    = 65535
  }

  # ICMP (Ping)
  ingress {
    protocol   = "1"         # ICMP
    rule_no    = 107
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 0           # ICMP type 0 = all
    to_port    = 0           # ICMP code 0 = all
  }

  # Egress - allow all outbound traffic
  egress {
    protocol   = "-1"
    rule_no    = 100
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 0
    to_port    = 0
  }

  tags = {
    Name = "Main ACL"
  }
}


#Creating ECR Repo
resource "aws_ecr_repository" "ecr_repo"{
  name ="repository-for-docker-images"
  image_scanning_configuration {
    scan_on_push = true
  }


}
  #Creating the key pair
  resource "aws_key_pair" "auth_key"{
    key_name = var.key_name
   public_key = var.key_value
  }

  #create s3 bucket
  resource "aws_s3_bucket" "devops-project-terraform-state" {
    bucket = "devops-project-terrafom-state-2"
    }
   

#creating Versioning for s3 bucket
resource "aws_s3_bucket_versioning" "bucket_versioning" {
  bucket = aws_s3_bucket.devops-project-terraform-state.id

  versioning_configuration {
    status = "Enabled"
  }
}


#creating the Jenkins instance and configuring it
resource "aws_instance" "Jenkins_server" {
  ami = var.ami
  instance_type = var.instance_type
  availability_zone = var.availability_zone
  subnet_id =  aws_subnet.public_subnet1.id
   associate_public_ip_address = true 

  
  key_name = var.key_name
  vpc_security_group_ids = [aws_security_group.jenkins_Sg.id]
  user_data = file("installation-files/jenkins_install.sh")
  tags ={
    Name ="Jenkins Installation"
  }
}


resource "aws_instance" "Sonarqube" {
  ami= var.sonarqubeami
  instance_type = var.instance_type2
  availability_zone = var.availability_zone
  subnet_id= aws_subnet.public_subnet1.id
  key_name = var.key_name
  vpc_security_group_ids = [ aws_security_group.Sonarqube_Sg.id ]
tags = {
  Name= "sonarqube"
}
  
}
#creating the Ansible instance and configuring it
resource "aws_instance" "Ansible_server" {
  ami = var.ami
  instance_type = var.instance_type
  availability_zone = var.availability_zone
  subnet_id =  aws_subnet.public_subnet1.id
   associate_public_ip_address = true 

  
  key_name = var.key_name
  vpc_security_group_ids = [aws_security_group.jenkins_Sg.id]
  user_data = file("installation-files/Ansible.sh")
  tags ={
    Name ="Ansible"
  }

}
#Garfana instance Creation
resource "aws_instance" "Garfana_server" {
  ami = var.ami
  instance_type = var.instance_type
  availability_zone = var.availability_zone
  subnet_id =  aws_subnet.public_subnet1.id
   associate_public_ip_address = true 

  
  key_name = var.key_name
  vpc_security_group_ids = [aws_security_group.Garfana_Sg.id]
  user_data = file("installation-files/Garfana.sh")
  tags ={
    Name ="Garfana"
  }
}

#creating production instance 
 resource "aws_launch_template" "production_server"{
instance_type=var.instance_type
image_id = var.ami
 vpc_security_group_ids = [
    aws_security_group.http_Sg.id
  ]
key_name = var.key_name

 }

 #Creating autoscaling in aws
 resource "aws_autoscaling_group" "app_sg"{
  name= "app-sg"
  max_size= 2
  min_size= 1
  desired_capacity= 2
  health_check_type= "EC2"
  launch_template {
    id      = aws_launch_template.production_server.id
    version = "$Latest"
  }
  vpc_zone_identifier= [aws_subnet.public_subnet1.id,aws_subnet.public_subnet2.id]

 target_group_arns= [aws_lb_target_group.app_target_group.arn]

 }
 #Creating the target group
 resource "aws_lb_target_group" "app_target_group" {
  name= "app-target-group"
  port= 80
  target_type = "instance"
  protocol= "HTTP"
  vpc_id = aws_vpc.production_vpc.id
   
 }

# creating loadbalancer
resource "aws_lb" "app_lb" {
  name = "app-lb"
  internal = false
  load_balancer_type = "application"
  security_groups = [aws_security_group.lb_sg.id]
  subnets = [ aws_subnet.public_subnet1.id,
    aws_subnet.public_subnet2.id]
}

#creating loadbalancer listener
resource "aws_lb_listener" "lb_listener" {
 load_balancer_arn = aws_lb.app_lb.arn
 port= "80"
 protocol = "HTTP"
 default_action{ 
  type= "forward"
  target_group_arn = aws_lb_target_group.app_target_group.arn
}

}

