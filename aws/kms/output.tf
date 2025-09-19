output "aws_kms_alias" {
  value = data.aws_kms_alias.this
}

output "security_profile_ids" {
  value = { for k, v in data.aws_connect_security_profile.this : k => v.id }
}

output "admin_security_profile_id" {
  value = data.aws_connect_security_profile.this["Admin"].id
}

# output "security_profile_organization_resource_ids" {
#   value = { for k, v in data.aws_connect_security_profile.this : k => v.organization_resource_id }
# }

# output "security_profile_permissions" {
#   value = { for k, v in data.aws_connect_security_profile.this : k => v.permissions }
# }

# output "security_profile_tags" {
#   value = { for k, v in data.aws_connect_security_profile.this : k => v.tags }
# }