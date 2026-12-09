output "file_path" {
  value = local_file.this.filename
}

output "file_sha256" {
  value = local_file.this.content_sha256
}
