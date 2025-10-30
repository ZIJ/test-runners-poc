terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.5.0"
    }
  }
}


provider "google" {
  project = var.project_id
}

locals {
  bucket_name = lower(format("%s%s", var.bucket_name_prefix, random_id.suffix.hex))
}

resource "random_id" "suffix" {
  # 3 bytes -> 6 lowercase hex chars
  byte_length = 3
}

resource "google_storage_bucket" "test" {
  name          = local.bucket_name
  location      = var.location
  storage_class = "STANDARD"

  # Allows destroy without manually emptying the bucket (useful for test automation)
  force_destroy = true

  labels = {
    env        = "test"
    managed_by = "opentofu"
  }
}

