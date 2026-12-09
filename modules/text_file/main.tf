resource "local_file" "this" {
  filename = var.filename
  content  = "[${upper(var.environment)}] ${var.content}"
}