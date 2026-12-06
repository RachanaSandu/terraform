resource "aws_instance" "roboshop" {
  ami                    = var.ami_id # left and right side names no need to be same.
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_all.id]

  tags = var.ec2_tags


  # provisioners--> 1)local-exec(in laptop)  2)remote-exec(in server)    

  /*LOCAL_EXEC*/

  provisioner "local-exec" {                        #Creation time provisioner
    command = "echo ${self.private_ip} > inventory" #it will create a inventory file and print roboshop private ip in inventory file.
  }                                                 #terraform apply -auto-approve command will work here


  /* provisioner "local-exec" {  #creation time provisioner
    command = "${self.private_ip} > inventory"   #here i removed echo, so it will get error, for ignoring errors use on_failure = continue
    on_failure = continue  #ignoring errors 
  } */


  provisioner "local-exec" { #Destroy time provisioner
    command = "echo 'instance is destroyed'"
    when    = destroy #terraform destroy -auto-approve command will work
  }

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = self.public_ip
  }

  /*REMOTE_EXEC*/

  provisioner "remote-exec" { #Creation time provisioner
    inline = [
      "sudo dnf install nginx -y", #here you can give services/commands do you want to run
      "sudo systemctl start nginx",
    ]
  }

  provisioner "remote-exec" { #Destroy time provisioner
    when = destroy
    inline = [
      "sudo systemctl stop nginx" #whenever you want to terminate/destroy service you should STOP the service first then next terminate. 
    ]
  }
}

resource "aws_security_group" "allow_all" {
  name        = var.sg_name
  description = var.sg_description

  ingress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }
  egress {
    from_port        = var.from_port
    to_port          = var.to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = var.sg_tags
}

