output "generated_file" {
  value = module.report_file.file_path
}

output "audit_file_path" {
  value = module.audit_file.file_path
}

output "audit_file_checksum" {
  value = module.audit_file.file_sha256
}