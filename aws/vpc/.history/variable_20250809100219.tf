variable "cidr_block" {
  description = "The CIDR block for the VPC"
  default     = "172.29.0.0/16"
}   

variable "subnet_cidrs" {
 type        = list(string)
 description = "Public Subnet CIDR values"
 default     = ["172.29.1.0/24", "172.29.2.0/24","172.29.3.0/24","172.29.4.0/24","172.29.5.0/24","172.29.6.0/24"]
}

variable "azs" {
 type        = list(string)
 description = "Availability Zones"
 default     = ["us-east-1a", "us-east-1b", "us-east-1c", "us-east-1d", "us-east-1e", "us-east-1f"]
 }