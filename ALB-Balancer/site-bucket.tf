# Бакет для статического сайта (БЕЗ шифрования)
resource "yandex_storage_bucket" "site-bucket" {
  bucket    = "kadancev-hw-site-2026"
  folder_id = var.folder_id
  force_destroy = true

  anonymous_access_flags {
    read = true
    list = false
  }

  website {
    index_document = "index.html"
    error_document = "error.html"
  }
}
