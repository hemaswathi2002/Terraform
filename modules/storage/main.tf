resource "aws_s3_bucket" "main" {
  bucket = "-bucket-${random_id.rand.hex}"
  tags   = { Name = "bucket" }
}

resource "random_id" "rand" {
  byte_length = 4
}
