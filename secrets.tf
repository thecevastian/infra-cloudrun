resource "google_secret_manager_secret" "mensaje" {
  secret_id = "mensaje-bienvenida"

  replication {
    auto {}
  }
}