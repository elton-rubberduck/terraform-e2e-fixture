# Probe for the site's Bugs report: two known misconfigurations.
resource "aws_security_group" "jump" {
  name = "jump"

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_s3_bucket" "exports" {
  bucket = "web-probe-exports"
  acl    = "public-read"
}
