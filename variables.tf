variable "qbusiness_applications" {
  description = <<EOT
Map of qbusiness_applications, attributes below
Required:
    - display_name
    - iam_service_role_arn
    - identity_center_instance_arn
Optional:
    - description
    - region
    - tags
    - attachments_configuration (block):
        - attachments_control_mode (required)
    - encryption_configuration (block):
        - kms_key_id (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    display_name                 = string
    iam_service_role_arn         = string
    identity_center_instance_arn = string
    description                  = optional(string)
    region                       = optional(string)
    tags                         = optional(map(string))
    attachments_configuration = optional(list(object({
      attachments_control_mode = string
    })))
    encryption_configuration = optional(list(object({
      kms_key_id = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

