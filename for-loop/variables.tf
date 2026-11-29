variable "ami_id" {
  type        = string
  default     = "ami-0220d79f3f480ecf5"
  description = "AMI ID of joindevops RHEL9"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "ec2_tags" {
  type = map(string)
  default = {
    Name    = "Roboshop"
    purpose = "variables-demo"
  }
}

variable "sg_name" {
  #default = "vars-file-allow-all"
  default = "allow-all"
}

variable "sg_description" {
  default = "allowing all ports from internet"
}

variable "from_port" {
  default = 0
}

variable "to_port" {
  type    = number
  default = 0
}

variable "cidr_blocks" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "sg_tags" {
  default = {
    Name = "allow-all"
  }
}

variable "environment" {
  #default = "dev"
  default = "prod"
}

variable "instances" {
  /*  default = {
    mongodb = "t3.micro"   # each keyword is assigned for every iteration. you will get each.key and each.value
    redis = "t3.micro"
    mysql = "t3.small"
    rabbitmq = "t3.micro"
  } */
  default = ["mongodb", "redis", "mysql", "rabbitmq"]
}

variable "zone_id" {
  default = "Z0011392318EM9G620EQB"
}

variable "domain_name" {
  default = "rachanadev.online"
}