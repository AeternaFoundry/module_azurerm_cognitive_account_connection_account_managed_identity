variable "cognitive_account_connection_account_managed_identities" {
  description = <<EOT
Map of cognitive_account_connection_account_managed_identities, attributes below
Required:
    - category
    - cognitive_account_id
    - metadata
    - name
    - target
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    category             = string
    cognitive_account_id = string
    metadata             = map(string)
    name                 = string
    target               = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_account_managed_identities : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9_-]{2,32}$", v.name))
      )
    ])
    error_message = "`name` must be between 3 and 33 characters long, start with an alphanumeric character, and contain only alphanumeric characters, dashes(-) or underscores(_)."
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_account_managed_identities : (
        contains(["AIServices", "AzureKeyVault", "AzureOpenAI", "AzureStorageAccount"], v.category)
      )
    ])
    error_message = "must be one of: \"AIServices\", \"AzureKeyVault\", \"AzureOpenAI\", \"AzureStorageAccount\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_account_managed_identities : (
        length(v.target) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

