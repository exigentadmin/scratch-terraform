# Example 1: Using JSON files as input variables and local variables

# In this example, we will use the yoda.json file as an input variable,
#  have Terraform use the jsondecode function in the locals, 
#  and then finally output the results.
# Ensure you have the yoda.json file in the same directory as this Terraform configuration.

# terraform init
# terraform apply -var="json_input=yoda.json"

variable "json_input" {
  description = "Path to the JSON input file"
  type        = string
}

locals {
  input_data = jsondecode(file(var.json_input))
}

output "name" {
  value = local.input_data.name
}

output "age" {
  value = local.input_data.age
}

output "city" {
  value = local.input_data.city
}