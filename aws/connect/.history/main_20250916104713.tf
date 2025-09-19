locals {

    instance_id = "367e6cf4-4895-4f12-8497-d4e25c791568"
}

data "aws_connect_routing_profile" "this" {
  instance_id = local.instance_id
  for_each    = toset(["Basic Routing Profile"])
  name        = each.key
}

data "aws_connect_security_profile" "this" {
  instance_id = local.instance_id
  for_each    = toset(["Admin", "Agent", "CallCenterManager", "QualityAnalyst"])
  name        = each.key
}

data "aws_connect_queue" "this" {
  instance_id = local.instance_id
  for_each    = toset(["BasicQueue"])
  name        = each.key
}

output "routing_profile_id" {
    value = data.aws_connect_routing_profile.this["Basic Routing Profile"].routing_profile_id
}

output "security_profile_id" {
    value = data.aws_connect_security_profile.this["Agent"].security_profile_id
}


resource "aws_connect_user" "this" {
  instance_id        = aws_connect_instance.this.id
  name               = "this"
  password           = "Password123"
  routing_profile_id = data.aws_connect_routing_profile.this["Basic Routing Profile"].routing_profile_id

  security_profile_ids = [
    aws_connect_security_profile.this.security_profile_id
  ]

  identity_info {
    first_name = "this"
    last_name  = "this2"
  }

  phone_config {
    after_contact_work_time_limit = 0
    phone_type                    = "SOFT_PHONE"
  }
}