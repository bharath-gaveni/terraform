variable "am_id" {
    type = string
    default = "ami-09c813fb71547fc4f"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "ec2_tags" {
    type = map
    default = {
        Name = "Terraform"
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