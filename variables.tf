variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-west-2"

}

variable "instance_type" {
  description = "The type of instance to use"
  type        = string
  default     = "t3.micro"

}

variable "instance_name" {
  description = "The name tag for the instance"
  type        = string
  default     = "NewvariableTerraformInstance"

}
