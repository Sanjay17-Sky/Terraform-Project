resource "aws_vpc" "demo_vpc" {
  cidr_block = var.cidr_block
  region     = "us-east-1"
}

resource "aws_subnet" "demo_subnet1" {
  vpc_id                  = aws_vpc.demo_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true
}

resource "aws_subnet" "demo_subnet2" {
  vpc_id                  = aws_vpc.demo_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "demo_igw" {
  vpc_id = aws_vpc.demo_vpc.id
  region = "us-east-1"
}

resource "aws_route_table" "demo_route_table" {
  vpc_id = aws_vpc.demo_vpc.id
  region = "us-east-1"

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.demo_igw.id
  }


}

resource "aws_route_table_association" "demo_rta1" {
  subnet_id      = aws_subnet.demo_subnet1.id
  route_table_id = aws_route_table.demo_route_table.id
}
resource "aws_route_table_association" "demo_rta2" {
  subnet_id      = aws_subnet.demo_subnet2.id
  route_table_id = aws_route_table.demo_route_table.id
}

resource "aws_security_group" "demo_sg" {
  name   = "demo_sg"
  vpc_id = aws_vpc.demo_vpc.id
  ingress {
    description = "allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web-server1" {
  ami                    = "ami-02fffd5f990bcc920"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.demo_subnet1.id
  vpc_security_group_ids = [aws_security_group.demo_sg.id]
  user_data              = file("userdata.sh")
}

resource "aws_instance" "web-server2" {
  ami                    = "ami-02fffd5f990bcc920"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.demo_subnet2.id
  vpc_security_group_ids = [aws_security_group.demo_sg.id]
  user_data              = file("userdata1.sh")
}

resource "aws_s3_bucket" "demo_bucket" {
  bucket = "demo-bucket-terraform-123456789"
}

resource "aws_lb" "demo_lb" {
  name               = "demo-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.demo_sg.id]
  subnets            = [aws_subnet.demo_subnet1.id, aws_subnet.demo_subnet2.id]
}

resource "aws_lb_target_group" "demo_tg" {
  name     = "demo-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.demo_vpc.id

  health_check {
    path = "/"
    port = "traffic-port"
  }
}

resource "aws_lb_target_group_attachment" "demo-tga1" {
  target_group_arn = aws_lb_target_group.demo_tg.arn
  target_id        = aws_instance.web-server1.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "demo-tga2" {
  target_group_arn = aws_lb_target_group.demo_tg.arn
  target_id        = aws_instance.web-server2.id
  port             = 80
}

resource "aws_lb_listener" "demo_listener" {
  load_balancer_arn = aws_lb.demo_lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.demo_tg.arn
  }
}

output "loadbalancerdns" {
  value = aws_lb.demo_lb.dns_name
}
