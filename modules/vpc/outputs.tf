output "VPC_ID" {
  value = aws_vpc.main.id
}


output "CIDR" {
  value = aws_vpc.main.cidr_block
}

