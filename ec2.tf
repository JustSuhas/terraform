resource "aws_instance" "terraform" {
  ami           = "ami-09c813fb71547fc4f"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_all_tf.id]

  tags = {
    Name = "terraform"
    Terraform = true
  }
}

resource "aws_security_group" "allow_all_tf" {
  name        = "allow_all_from_tf"
  description = "Allows all traffic"

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1" #Indicates all protocols
    cidr_blocks = ["0.0.0.0/0"] #internet
  }

  ingress {
    from_port = 0
    to_port = 0
    protocol = "-1" #Indicates all protocols
    cidr_blocks = ["0.0.0.0/0"] #internet
  }

  tags = {
    Name = "allow_all_from_terrafrom"
  }
}