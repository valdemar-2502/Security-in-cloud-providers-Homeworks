resource "yandex_kms_symmetric_key" "bucket-key" {
  name              = "bucket-encryption-key"
  description       = "KMS key for encrypting the bucket"
  default_algorithm = "AES_256"
  rotation_period   = "8760h" // Ротация раз в год
}
