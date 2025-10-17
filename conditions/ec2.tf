resource "aws_instance" "terraform" {
    vpc_security_group_ids = [aws_security_group.allow_all.id]
    ami = "ami-09c813fb71547fc4f"
    instance_type = var.Environment == "dev" ? "t3.micro" : "t3.large"

    tags = {
        Name = "terraformbharath"
        terraform = "true"
    }
}


resource "aws_security_group" "allow_all" {
  name        = "security-allow-all"

  tags = {
    Name = "Display-allow-all"
  }

   ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1" # allow all ports like ssh tcp 
    cidr_blocks      = ["0.0.0.0/0"]
  }

   egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

}