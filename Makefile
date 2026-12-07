VALID_REGIONS := us-east-1 us-west-2
TF_DIR := terraform/environments/$(REGION)

.PHONY: help fmt validate tflint plan apply init

help: ## Show this help
	@echo "Usage: make <target> [REGION=us-east-1|us-west-2]"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

fmt: ## Format all Terraform files (recursive)
	terraform fmt -recursive

validate: ## Validate Terraform in the selected region
	cd $(TF_DIR) && terraform validate

tflint: ## Lint Terraform files with tflint
	tflint --recursive

plan: ## Generate a Terraform plan for the selected region
	cd $(TF_DIR) && terraform plan -out=$(REGION)tfplan .

apply: ## Apply the last saved plan for the selected region
	cd $(TF_DIR) && terraform apply $(REGION).tfplan

init: ## Initialize Terraform in the selected region
	cd $(TF_DIR) && terraform init

