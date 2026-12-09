# DevOps Winter Arc — Day 53: Terraform Modules

Reusable Infrastructure as Code (IaC) lab demonstrating how to organize Terraform configurations into clean, modular components using a **Root Module** and a reusable **Child Module**.

## 🏗️ Architecture Diagram

![Terraform Modules Architecture](screenshots/architecture-diagram.png)

## 🎯 Lab Objectives

* Understand the difference between **Root Modules** and **Child Modules**.
* Structure module directories cleanly (`main.tf`, `variables.tf`, `outputs.tf`).
* Pass input variables (`var.*`) from a root module into a child module.
* Expose and consume module outputs (`module.<NAME>.<OUTPUT>`).
* Reuse a single module multiple times with different configurations (`dev` and `prod` environments).
* Practice safe state management and clean Git hygiene (`.gitignore`).

## 📂 Project Structure

```text
day53-terraform-modules/
├── main.tf                         # Root module calling the child module twice
├── outputs.tf                      # Root outputs exposing child module values
├── .gitignore                      # Ignores .terraform/ and *.tfstate files
├── README.md                       # Project documentation
├── screenshots/
│   └── architecture-diagram.png    # Architecture overview diagram
└── modules/
    └── text_file/                  # Reusable child module
        ├── main.tf                 # local_file resource definition
        ├── variables.tf            # Input variables (filename, content, environment)
        └── outputs.tf              # Outputs (file_path, file_sha256)
```

## 🚀 How to Run

1. **Initialize the working directory and download providers/modules:**
   ```bash
   terraform init
   ```

2. **Format and validate the configuration:**
   ```bash
   terraform fmt -recursive
   terraform validate
   ```

3. **Preview the execution plan:**
   ```bash
   terraform plan
   ```

4. **Apply the configuration to generate the files:**
   ```bash
   terraform apply -auto-approve
   ```

5. **Inspect outputs and generated files:**
   ```bash
   terraform output
   cat report.txt
   cat audit.log
   ```

6. **Clean up all created resources:**
   ```bash
   terraform destroy -auto-approve
   ```

## 🧩 Core Concepts Summary

| Concept | Description |
| :--- | :--- |
| **Root Module** | The top-level working directory where Terraform commands (`init`, `plan`, `apply`) are executed. |
| **Child Module** | A reusable sub-module (`modules/text_file`) invoked via a `module` block to encapsulate resource logic. |
| **`source` Argument** | Specifies where Terraform loads the module from (local path `./modules/text_file`, Git URL, or Terraform Registry). |
| **Input Variables** | Parameters defined in `variables.tf` that customize module behavior without hardcoding values. |
| **Module Outputs** | Return values defined in `outputs.tf` allowing parent modules or other resources to reference generated attributes. |
| **Terraform Registry** | Public/private hub for sharing versioned, community-verified modules (e.g., `terraform-aws-modules/vpc/aws`). |

## 🛡️ Security & Best Practices

* **No Secrets in Code:** Never hardcode credentials, tokens, or sensitive values inside `.tf` files.
* **State Exclusion:** `.terraform/`, `*.tfstate`, and `*.tfvars` are excluded via `.gitignore` to prevent leaking sensitive metadata to version control.