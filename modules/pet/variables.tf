#variable "length" {
#  type = number
#  description = "Number of words in the pet name."
#  validation {
#    condition = var.length >= 1
#    error_message = "length must be at least 1."
#  }
#}

#variable "prefix_length" {
#  type = number
#  default = 4
#  description = "Length of the random prefix."
#  validation {
#    condition = var.prefix_length >= 2
#    error_message = "prefix_length must be at least 2."
#  }
#}

variable "settings" {
  type = object({
    length = number
    prefix_length = number
  })
}
