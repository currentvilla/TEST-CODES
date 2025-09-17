run "check_subnets_fail" {
  command = plan

  assert {
    condition     = length([aws_subnet.public_a, aws_subnet.public_c]) == 3
    error_message = "サブネットは3つ必要です（失敗するはずのテスト）"
  }
}
