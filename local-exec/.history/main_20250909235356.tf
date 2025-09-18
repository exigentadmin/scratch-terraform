resource "null_resource" "query_routing_profiles" {
  provisioner "local-exec" {
    command = "aws connect list-routing-profiles --instance-id 94fb6307-2cbf-4ba4-8cc9-d30da38e2a6d --output json"
    #command = "aws connect list-routing-profiles --instance-id 94fb6307-2cbf-4ba4-8cc9-d30da38e2a6d --query 'RoutingProfileSummaryList[*].[Id, Name]' --output json"
    #command = "aws connect list-routing-profiles --instance-id 94fb6307-2cbf-4ba4-8cc9-d30da38e2a6d --query 'RoutingProfileSummaryList[*].[Id, Name]' --output json"
    environment = {
      AWS_DEFAULT_REGION = "us-east-1"
    }
  }
}

resource "local_file" "routing" {
    content  = null_resource.query_routing_profiles.provisioner[0].command
    filename = "routing_profiles.json"
}
   


output "stuff" {
  value = null_resource.query_routing_profiles  
  
}
# resource "null_resource" "example" {
#   provisioner "local-exec" {
#     interpreter = ["PowerShell", "-Command"]
#     command     = "Get-Date"
#   }
# }

# output "command_result" {
#   value = null_resource.example
# }


# resource "null_resource" "query_instances" {
#   provisioner "local-exec" {
#     command = "aws ec2 describe-instances --query 'Reservations[*].Instances[*].[InstanceId, Tags[?Key==`Name`].Value|]' --output json"
#     environment = {
#       AWS_DEFAULT_REGION = "us-east-1"
#     }
#   }

#   # Use the output from the command to create a map of strings
#   # This requires capturing the output, which can be done via a script or file
#   # For example, write the output to a file and read it in a locals block
#   triggers = {
#     # Trigger the resource to run the command
#     run = self.id
#   }
# }

# locals {
#   # Assuming the command output is saved to a file like 'instances.json'
#   # This example uses a hypothetical file read; actual implementation may require a script
#   instance_map = {
#     for instance in jsondecode(file("instances.json")) : instance:inlineRefs{references="[{"type":"inline_reference","start_index":1566,"end_index":1569,"number":0,"url":"https://www.reddit.com/r/Terraform/comments/i9sx12/how_do_i_use_tf_variables_inside_a_localexec/","favicon":"https://imgs.search.brave.com/U-eHNCapRHVNWWCVPPMTIvOofZULh0_A_FQKe8xTE4I/rs:fit:32:32:1:0/g:ce/aHR0cDovL2Zhdmlj/b25zLnNlYXJjaC5i/cmF2ZS5jb20vaWNv/bnMvN2ZiNTU0M2Nj/MTFhZjRiYWViZDlk/MjJiMjBjMzFjMDRk/Y2IzYWI0MGI0MjVk/OGY5NzQzOGQ5NzQ5/NWJhMWI0NC93d3cu/cmVkZGl0LmNvbS8","snippet":"I recommend using a heredoc variable or local block (as funkyfreshmonke recommends) so you don't need to embed quotes within a quoted command string. It'll improve readability and let you use returns as a block rather than a long single-line string. ... Your problem is that you need to escape the quotes in the JSON data. You can do that with well-placed backslashes, but a more terraform-specific s…"}]"} => instance:inlineRefs{references="[{"type":"inline_reference","start_index":1581,"end_index":1584,"number":1,"url":"https://build5nines.com/terraform-convert-list-to-map-of-objects-using-for-loop/","favicon":"https://imgs.search.brave.com/WRVuTY0Eyc6L0I6AFzNsPkweLQtXK1J6ibN_np-NUeA/rs:fit:32:32:1:0/g:ce/aHR0cDovL2Zhdmlj/b25zLnNlYXJjaC5i/cmF2ZS5jb20vaWNv/bnMvOWQ5ZTk1Yjll/YzFmNjNiOGM0Yzgw/MzQ1MGEwMTllOThm/MDFjNzI0NTc4YmVh/MWU5MDExNDU2MmY3/MTIyZmEzZS9idWls/ZDVuaW5lcy5jb20v","snippet":"Terraform: Convert List To Map Of Objects (using For Loop) | Build5Nines\nTerraform is a powerful infrastructure-as-code tool that allows you to define and provision infrastructure resources. In some scenarios, you might need to\nTerraform: Convert List to Map of Objects (using for loop)\nTerraform is a powerful infrastructure-as-code tool that allows you to define and provision infrastructure resour…"}]"}
#   }
# }   