resource "awscc_connect_hours_of_operation" "this" {
  instance_arn = "arn:aws:connect:us-west-2:035685865751:instance/5f89d8a2-63ee-4d5f-8810-462cba28af11"
  name         = "Test Office Hours"
  description  = "Monday and Tuesday hours"
  time_zone    = "EST"

  config = [
    {
      day = "MONDAY"
      start_time = {
        hours   = 08
        minutes = 00
      }
      end_time = {
        hours   = 18
        minutes = 30
      }
    },
    {
      day = "TUESDAY"
      start_time = {
        hours   = 07
        minutes = 12
      }
      end_time = {
        hours   = 19
        minutes = 35
      }
    }
  ]

  hours_of_operation_overrides = [
    {
      override_name        = "Independence Day"
      override_description = "Independence Day Holiday"
      effective_from       = "2026-07-04"
      effective_till       = "2026-07-04"
      override_config = [
        {
          day = "SATURDAY"
          start_time = {
            hours   = 00
            minutes = 00
          }
          end_time = {
            hours   = 23
            minutes = 59
          }
        }
      ]
    }
  ]




}

