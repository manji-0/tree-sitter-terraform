provider "aws" {
  region = "us-west-2"
}

list "aws_instance" "unmanaged" {
  provider = aws
  config {
    filter {
      name   = "tag:ManagedBy"
      values = ["unmanaged"]
    }
  }
}

list "aws_s3_bucket" "all_buckets" {
  provider = aws
}
