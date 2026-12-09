terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}
module "report_file" {
  source   = "./modules/text_file"
  filename = "${path.module}/report.txt"
  content  = "Created by a reusable Terraform module."
}

module "audit_file" {
  source      = "./modules/text_file"
  filename    = "${path.module}/audit.log"
  content     = "System compliance check passed."
  environment = "prod"
}