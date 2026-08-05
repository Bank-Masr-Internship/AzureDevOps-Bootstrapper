#!/bin/bash

set -e

REPO_NAME="$1"

ORG_NAME="BankMasrProject"
PROJECT_NAME="Bank_Masr"
TEMPLATE_REPO="Project-Template"

WORKDIR=$(mktemp -d)

echo "======================================"
echo "Repository : $REPO_NAME"
echo "Working Dir: $WORKDIR"
echo "======================================"

cd "$WORKDIR"

echo "Cloning template repository..."

git clone "https://${AZDO_USERNAME}:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${TEMPLATE_REPO}"

echo "Cloning new repository..."

git clone "https://${AZDO_USERNAME}:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${REPO_NAME}"

echo "Copying template..."

shopt -s dotglob

cp -R "${TEMPLATE_REPO}/"* "${REPO_NAME}/"

cd "${REPO_NAME}"

echo "Removing copied .git folder..."

rm -rf .git

git init

git config user.name "Azure DevOps Bootstrapper"
git config user.email "bootstrapper@local"

git remote add origin "https://${AZDO_USERNAME}:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${REPO_NAME}"

git checkout -b main

echo "Creating initial commit..."

git add .

git commit -m "Initial project template"

echo "Pushing..."

git push -u origin main --force

echo "Cleaning..."

cd ~

rm -rf "$WORKDIR"

echo "======================================"
echo "Repository populated successfully."
echo "======================================"
