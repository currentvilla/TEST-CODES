provider "aws" {
  region = "ap-northeast-1"
}

resource "aws_instance" "app" {
  ami           = "ami-0123456789abcdef0" # ダミーOK、planではただの文字列扱い
  instance_type = "t2.micro"

  tags = {
    Name        = "my-app"
    Environment = "dev"
  }
}

