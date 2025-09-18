output "security_profile_arns" {
  value = { for k, v in data.aws_connect_security_profile.this : k => v.arn }
}

output "security_profile_descriptions" {
  value = { for k, v in data.aws_connect_security_profile.this : k => v.description }
}

output "security_profile_ids" {
  value = { for k, v in data.aws_connect_security_profile.this : k => v.id }
}