# locals {
#   subnets = {
#     "Subnet1" = {
#       first_name      = "Joan"
#       last_name       = "Jett"
#       routing_profile = data.aws_connect_routing_profile.BasicRoutingProfile.routing_profile_id
#     },
#     "Subnet2" = {
#       first_name      = "Mickey"
#       last_name       = "Spillane"
#       routing_profile = module.Routing_Profile.RP_24_7
#     },
#     "Subnet3" = {
#       first_name      = "Chuck"
#       last_name       = "Norris"
#       routing_profile = module.Routing_Profile.RP_Office_Hours
#     },
#     "Subnet4" = {
#       first_name      = "Martin"
#       last_name       = "Lawrence"
#       routing_profile = module.Routing_Profile.RP_24_7
#     },
#     "Subnet5" = {
#       first_name      = "Patrice"
#       last_name       = "O'neal"
#       routing_profile = module.Routing_Profile.RP_Office_Hours
#     }
#   }
# }