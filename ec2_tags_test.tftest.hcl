run "check_instance_tags" {
  command = plan

  assert {
    condition     = aws_instance.app.tags["Name"] == "my-app"
    error_message = "EC2タグ 'Name' が 'my-app' ではありません"
  }

  assert {
    condition     = aws_instance.app.tags["Environment"] == "dev"
    error_message = "EC2タグ 'Environment' が 'dev' ではありません"
  }
}
