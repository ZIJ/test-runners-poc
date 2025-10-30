variable "project_id" {
  description = "GCP project ID to use."
  type        = string
  default     = "devstage-419614"
}

variable "location" {
  description = "GCS bucket location (region or multi-region)."
  type        = string
  default     = "US"
}

variable "bucket_name_prefix" {
  description = "Prefix for the bucket name (lowercase, letters, numbers, hyphens). A random suffix is appended to ensure uniqueness."
  type        = string
  default     = "otf-test-"
}
