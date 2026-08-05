#!/bin/bash

set -e

REPO_NAME="$1"

ORG_NAME="BankMasrProject"
PROJECT_NAME="Bank_Masr"
TEMPLATE_REPO="Project-Template"

WORKDIR=$(mktemp -d)

echo "======================================"
echo "Repository : $REPO_NAME"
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

echo "Removing copied .git..."

rm -rf .git

git init

git config user.name "Azure DevOps Bootstrapper"
git config user.email "bootstrapper@local"

git remote add origin "https://${AZDO_USERNAME}:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${REPO_NAME}"

git checkout -b main

git add .

if git diff --cached --quiet
then
    echo "Nothing to commit."
else
    git commit -m "Initial project template"
    git push -u origin main --force
fi

cd ~

rm -rf "$WORKDIR"

echo "Repository populated successfully."