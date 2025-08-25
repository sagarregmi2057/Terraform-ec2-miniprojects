
# first the provider says what region it will work in
provider "aws" {
  # frankfurt
  region = "us-east-1"
}
# the resources says what is the things we are working on and type of service with name we are using 

resource "aws_instance" "devops" {
  ami           = "ami-00ca32bbc84273381"
  instance_type = "t3.micro"
  tags = {
    Name = "MyFirstTerraformInstance"
  }

}
