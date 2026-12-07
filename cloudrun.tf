resource "google_cloud_run_v2_service" "hola" {
  name                = "hola-terraform"
  location            = var.region
  deletion_protection = false

  template {
    service_account = google_service_account.cloudrun_hola.email
    containers {
      image = "us-docker.pkg.dev/cloudrun/container/hello"
      env {
        name = "MENSAJE"
        value_source {
          secret_key_ref {
            secret  = google_secret_manager_secret.mensaje.secret_id
            version = "latest"
          }
        }
      }
    }
  }

  depends_on = [google_secret_manager_secret_iam_member.sa_lee_mensaje]

}

