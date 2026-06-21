variable "queue_name" {
  type        = string
  description = "Queue name"
}

variable "visibility_timeout_seconds" {
  type        = number
  description = "Visibility timeout for queue messages"
}

