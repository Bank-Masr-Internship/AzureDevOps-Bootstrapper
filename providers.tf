terraform {
  required_providers {

    azuredevops = {
      source  = "microsoft/azuredevops"
      version = "~> 1.0"
    }

    null = {
      source = "hashicorp/null"
    }
  }
}

provider "azuredevops" {
  org_service_url       = var.organization_url
  personal_access_token = var.pat
}