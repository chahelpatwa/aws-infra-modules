#ec2.tf
#key pair 
resource aws_key_pair my_key {
  key_name =  "${var.env}-infra-app-key"
  public_key = file("terra-key-ec2.pub")

  tags = {
    Environment = var.env
  }
} 

#VPC & Security Group
resource aws_default_vpc default{
}

resource aws_security_group sc_grp{
  name = "${var.env}-infra-app-sg"
  description =  "TF generated SG"
  vpc_id = aws_default_vpc.default.id

#inbound rules
  ingress{
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH open" 
  }

  ingress{
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP open"
  }
 
#outbound rules
  egress{
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "All access open outbound"
  }

  tags = {
    Name = "${var.env}-automate-sg"
}
}

#ec2 instance
resource aws_instance local_instance{
  count = var.instance_count 
  
  depends_on = [ aws_security_group.sc_grp ]
				
  key_name = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.sc_grp.name]
  instance_type =  var.instance_type 
  ami = var.ec2_ami_id

  root_block_device {
    volume_size = var.env == "prd" ? 20 : 10 
     volume_type = "gp3"
  }

  tags = {
    Name = "${var.env}-infra-app-instance"
    Environment = var.env 
  }
}

