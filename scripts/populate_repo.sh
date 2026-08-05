#!/bin/bash

set -e

REPO_NAME="$1"

ORG_NAME="BankMasrProject"
PROJECT_NAME="Bank_Masr"
TEMPLATE_REPO="Project-Template"

WORKDIR=$(mktemp -d)

echo "========================================="
echo "Repository : $REPO_NAME"
echo "========================================="

cd "$WORKDIR"

echo "Cloning template repository..."

git clone "https://${AZDO_USERNAME}:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${TEMPLATE_REPO}"

echo "Cloning new repository..."

git clone "https://${AZDO_USERNAME}:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${REPO_NAME}"

echo "Entering new repository..."

cd "$REPO_NAME"

echo "Removing default README..."

rm -f README.md

echo "Copying project template..."

cp -R ../${TEMPLATE_REPO}/* .

echo "Copying hidden files..."

find ../${TEMPLATE_REPO} -maxdepth 1 -type f -name ".*" ! -name ".git" -exec cp {} . \;

echo "Configuring Git..."

git config user.name "Azure DevOps Bootstrapper"
git config user.email "bootstrapper@local"

echo "Adding files..."

git add .

if git diff --cached --quiet
then
    echo "Nothing to commit."
else
    echo "Creating initial commit..."

    git commit -m "Initial project template"

    echo "Pushing..."

    git push origin main
fi

echo "Cleaning..."

cd ~

rm -rf "$WORKDIR"

echo "========================================="
echo "Repository populated successfully."
echo "========================================="