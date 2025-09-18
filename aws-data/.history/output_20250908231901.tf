output "security_profile_arns" {
  value = { for k, v in data.aws_connect_security_profile.this : k => v.arn }
}