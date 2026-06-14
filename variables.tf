variable "ami_id" {
  description = "The AMI ID to use for the instance"
  type        = string  
}

variable "instance_type" {
  description = "The type of instance to create"
  type        = string
  validation {
    condition     = contains(["t2.micro", "t3.micro", "t3a.micro"], var.instance_type)
    error_message = "Instance type must be one of: t2.micro, t3.micro, t3a.micro"
  }
}

variable "sg_ids" {
  type = list
}

#  Optional
variable "tags" {
    type = map
    default = {}
}