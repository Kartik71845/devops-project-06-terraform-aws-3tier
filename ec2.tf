resource "aws_key_pair" "tf_key" {
  key_name   = "terraform-key-new"
  public_key = file("terraform-key-new.pub")
  tags = {
    Name        = "terraform-key-new"
    Environment = "dev"
    Project = "aws-3tier"
  }
}

resource "aws_instance" "web_ec2" {                     # Web Server EC2 
  ami                         = "ami-0ecb62995f68bb549" # ubuntu server in us-east-1
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  associate_public_ip_address = true
  key_name                    = aws_key_pair.tf_key.key_name

  tags = {
    Name        = "tf-web-server-ec2"
    Environment = "dev"
    Project = "aws-3tier"
  }
}

resource "aws_instance" "app_ec2" {                     # Application Server EC2
  ami                         = "ami-0ecb62995f68bb549" # ubuntu server in us-east-1
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.private.id
  vpc_security_group_ids      = [aws_security_group.app_sg.id]
  associate_public_ip_address = false
  key_name                    = aws_key_pair.tf_key.key_name

  tags = {
    Name        = "tf-app-server-ec2"
    Environment = "dev"
    Project = "aws-3tier"
  }
}