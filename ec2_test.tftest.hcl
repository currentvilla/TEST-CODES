run "check_instance_type" {
  command = plan

  assert {
    condition     = aws_instance.app.instance_type == "t2.micro"
    error_message = "EC2のinstance_typeは t2.micro でなければなりません"
  }
}
