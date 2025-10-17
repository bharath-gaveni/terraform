resource "aws_instance" "terraform" {
    vpc_security_group_ids = [aws_security_group.allow_all.id]
    ami = "ami-09c813fb71547fc4f"
    instance_type = "t3.micro"

    tags = {
        Name = "terraformbharath"
        terraform = "true"
    }
    provisioner "local-exec" {
        command = "echo ${self.private_ip} > inventory"
        on_failure = continue
    }
    provisioner "local-exec" {
        command = "echo Instance destroyed successfully"        
        when = destroy
    }

    provisioner "remote-exec" {
        inline = [ 
            "sudo dnf install nginx -y",
            "sudo systemctl start nginx"
         ]
}   
    provisioner "remote-exec" {
        inline = [ 
            "sudo systemctl stop nginx",
            "echo succesfully stopped nginx"
         ]
         when = destroy
      
    }
     connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = self.public_ip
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