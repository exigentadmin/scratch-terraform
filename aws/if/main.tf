# If the toset is null the statement will fail
# for_each = toset(local.elements)

# If statement handles a null value for var.elements
# for_each = var.elements != null ? toset(var.elements) : toset([])


data "aws_launch_template" "this" {
  name = "sshandhomepage"
}


output "aws_launch_templates" {
    value = data.aws_launch_template.this
}



