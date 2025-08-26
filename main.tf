
# # first the provider says what region it will work in
# provider "aws" {
#   # frankfurt
#   region = "us-east-1"
# }
# # the resources says what is the things we are working on and type of service with name we are using 

# resource "aws_instance" "devops" {
#   ami           = "ami-00ca32bbc84273381"
#   instance_type = "t3.micro"
#   tags = {
#     Name = "MyFirstTerraformInstance"
#   }

# }

#variables

provider "aws" {
  region = var.aws_region

}
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

}


resource "aws_instance" "devopsautomaticami" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  tags = {
    Name = var.instance_name
  }

}
