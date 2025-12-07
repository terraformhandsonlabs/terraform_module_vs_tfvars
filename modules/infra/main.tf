# EC2 instance
resource "aws_instance" "server" {
  ami           = var.ami_id
  instance_type = var.instance_type
  tags = {
    Name = "${var.env_name}-ec2"
  }
}

# S3 bucket
resource "aws_s3_bucket" "bucket" {
  bucket = "${var.env_name}-demo-bucket-123897945"  # must be globally unique
  tags = {
    Name        = "${var.env_name}-bucket"
    Environment = var.env_name
  }
}