variable "project" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "component" {
  default = "cart"
}

variable "common_tags" {
  default = {
    Project   = "roboshop"
    Terraform = "true"
  }
}

/* variable "final_name" {
    default = "${var.project}-${var.environment}-${var.component}"
} */

# we can't reffer variables in variable
# ec2 name = cart
# ec2 name = roboshop-dev-cart , we may have cart component in any project, for knowing at which project of cart component is it, so use this roboshoshop-dev-cart name