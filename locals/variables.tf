variable "am_id" {
    type = string
    default = "ami-09c813fb71547fc4f"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "project" {
    default = "roboshop"
}

variable "Environment" {
    default = "dev"
}

# variable "common_name" {
#     default = "${var.project}-${var.Environment}"
# }

data "aws_ami" "joindevops" {
  owners           = ["973714476881"]
  most_recent = true

  filter {
    name   = "name"
    values = ["RHEL-9-DevOps-Practice"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

variable "common_tags" {
    type = map
    default = {
        Terraform = "true"
        project = "Roboshop"
        Environment = "Dev"
    }
}

variable "sg_name" {
    type = string
    default = "security-allow-all"
}

variable "dis_Name" {
    type = map
    default = {
        Name = "Display-allow-all"
    }
}

variable "traffic" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "ingress_from_port" {
    type = number
    default = 0
}

variable "ingress_to_port" {
    type = number
    default = 0
}

variable "egress_from_port" {
    type = number
    default = 0
}

variable "egress_to_port" {
    type = number
    default = 0
}

variable "all_protocol" {
    type = string
    default = "-1"
}