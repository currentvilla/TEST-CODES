run "check_subnets" {
  command = plan

  assert {
    condition     = length([aws_subnet.public_a, aws_subnet.public_c]) == 2
    error_message = "サブネットは2つ必要です"
  }
}
