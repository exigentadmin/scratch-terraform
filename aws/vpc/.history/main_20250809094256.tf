resource "aws_vpc" "vpc-SageMaker" {
  cidr_block         = "172.29.0.0/16"
  enable_dns_support = true


  tags = {
    Name = "vpc-SageMaker"
  }
}

