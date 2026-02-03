variable "env" {
  description = "this is env for my infra"
  type = string 
}

variable "bucket_name" {
  description = "this is bucket name for my infra"
  type = string
}

variable "instance_count" {
  description = "This is the no. of ec2 instance"
  type = number 
}

variable "instance_type" {
  description = "This is the instance type  of ec2 instance"
  type = string 
} 

variable "ec2_ami_id" {
  description = "This is the ami id of ec2 instance"
  type = string
}

variable "hash_key" {
  description = "This is the hash key for dynamodb infrastructure"
  type = string
}
