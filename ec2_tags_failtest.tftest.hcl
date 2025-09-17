run "check_instance_tags" {
  command = plan

  assert {
    condition     = aws_instance.app.tags["Name"] == "my-ins"
    error_message = "EC2タグ 'Name' が 'my-ins' ではありません"
  }

  assert {
    condition     = aws_instance.app.tags["Environment"] == "study"
    error_message = "EC2タグ 'Environment' が 'study' ではありません"
  }
}