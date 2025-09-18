data "aws_connect_security_profile" "this" {
  instance_id = "94fb6307-2cbf-4ba4-8cc9-d30da38e2a6d"
  for_each = toset([ "Admin", "Agent", "CallCenterManager", "QualityAnalyst" ])
  name        = "Basic Routing Profile"
}

