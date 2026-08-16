# Terraform snippet — secure service account and short-lived credentials (GCP)

# Minimal example: bind least-privilege role and disable key creation
resource "google_service_account" "ci_runner" {
  account_id   = "ci-runner"
  display_name = "CI Runner service account"
}

resource "google_project_iam_binding" "ci_runner_binding" {
  project = var.project_id
  role    = "roles/cloudfunctions.invoker" # example least-privilege
  members = ["serviceAccount:${google_service_account.ci_runner.email}"]
}

# Prevent key creation via IAM condition or org policy (example placeholder)
# Enforce Workload Identity and short-lived tokens in pipeline instead of long-lived keys.
