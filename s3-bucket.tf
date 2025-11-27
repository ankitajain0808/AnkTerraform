resource "aws_s3_bucket" "ankita" {
bucket = "ankita-jain"
tags = {
Name = "ankita"
}
}

resource "aws_s3_bucket_object" "myobject" {
bucket = aws_s3_bucket.ankita.id
key = "myprojectpage"
acl = "private"
source = "index.html"
etag = filemd5 ("index.html")
}