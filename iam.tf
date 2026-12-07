resource "google_cloud_run_v2_service_iam_member" "publico" {
  name     = google_cloud_run_v2_service.hola.name
  location = google_cloud_run_v2_service.hola.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}

resource "google_service_account" "cloudrun_hola" {
  account_id   = "sa-hola-terraform"
  display_name = "Cuenta de servicio para Cloud Run hola-terraform"
}

resource "google_secret_manager_secret_iam_member" "sa_lee_mensaje" {
  secret_id = google_secret_manager_secret.mensaje.secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = google_service_account.cloudrun_hola.member
}