output "amp_vpc_id" {
    description = "The ID of the VPC"
    value = "${aws_vpc.amp_vpc.id}"
  
}