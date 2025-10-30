# OpenTofu/Terraform: Minimal GCP Project

Creates a single Google Cloud Storage bucket with a random suffix (for global name uniqueness). Useful for testing deployment automation with OpenTofu.

## Prerequisites
- A GCP project and permissions to create resources.
- Credentials via Application Default Credentials (any one):
  - `gcloud auth application-default login`, or
  - `GOOGLE_APPLICATION_CREDENTIALS` pointing to a service account JSON key.

Note: Ensure the Cloud Storage API is enabled for your project (`storage.googleapis.com`).

## Variables
- `project_id` (default: `devstage-419614`): Your GCP project ID.
- `location` (optional): Bucket location/region; default `US`.
- `bucket_name_prefix` (optional): Prefix for bucket name; default `otf-test-`.

## Usage (OpenTofu)
```bash
tofu init
tofu plan
tofu apply -auto-approve

# Outputs include the bucket name and gs:// URL

# Cleanup
tofu destroy -auto-approve
```

To override the default project:
```bash
tofu plan -var project_id="ANOTHER_PROJECT_ID"
tofu apply -auto-approve -var project_id="ANOTHER_PROJECT_ID"
```

Terraform CLI works as well (`terraform init/plan/apply/destroy`).

## What Gets Created
- 1x GCS bucket (STANDARD class) with `force_destroy = true` for easy cleanup.

## Cost and Cleanup
This is a low-cost resource, but destroy when finished to avoid charges.
