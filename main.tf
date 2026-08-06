data "azuredevops_project" "project" {
  name = var.project_name
}

resource "azuredevops_git_repository" "repo" {
  project_id = data.azuredevops_project.project.id
  name       = var.repo_name

  initialization {
    init_type = "Uninitialized"
  }
}

resource "null_resource" "populate_repository" {

  depends_on = [
    azuredevops_git_repository.repo
  ]

  triggers = {
    repo = azuredevops_git_repository.repo.name
  }

  provisioner "local-exec" {

    command = "bash scripts/populate_repo.sh ${azuredevops_git_repository.repo.name}"

    environment = {
      AZDO_PAT     = var.pat
      AZDO_ORG     = "BankMasrProject"
      AZDO_PROJECT = var.project_name
    }
  }
}

resource "null_resource" "create_branches" {

  depends_on = [
    null_resource.populate_repository
  ]

  triggers = {
    repo = azuredevops_git_repository.repo.name
  }

  provisioner "local-exec" {

    command = "bash scripts/create_branches.sh ${azuredevops_git_repository.repo.name}"

    environment = {
      AZDO_PAT      = var.pat
      AZDO_ORG      = "BankMasrProject"
      AZDO_PROJECT  = var.project_name
      AZDO_USERNAME = "user"
    }
  }
}