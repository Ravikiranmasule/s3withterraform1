provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "my_bucket321_ashishpatna" {
  bucket        = var.bucket_name
  force_destroy = true
}

resource "aws_s3_object" "hello_file" {
  bucket = aws_s3_bucket.my_bucket321_ashishpatna.id
  key    = "hello.txt"
  source = "${path.module}/files/hello.txt"
  etag   = filemd5("${path.module}/files/hello.txt")
}

resource "aws_s3_object" "bye_file" {
  bucket = aws_s3_bucket.my_bucket321_ashishpatna.id
  key    = "bye.txt"
  source = "${path.module}/files/bye.txt"
  etag   = filemd5("${path.module}/files/bye.txt")
}

