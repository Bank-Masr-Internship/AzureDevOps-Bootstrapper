#!/bin/bash

set -ex

# Remove leading/trailing spaces from repository name
REPO_NAME="$(echo "$1" | xargs)"

ORG_NAME="BankMasrProject"
PROJECT_NAME="Bank_Masr"

WORKSPACE="$(pwd)"

echo "======================================"
echo "Repository Name : ${REPO_NAME}"
echo "Workspace       : ${WORKSPACE}"
echo "======================================"

echo "Creating temporary directory..."

TMP_DIR=$(mktemp -d)

cd "$TMP_DIR"

echo "Cloning new repository..."

git clone "https://user:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${REPO_NAME}"

cd "${REPO_NAME}"

git checkout -B main

echo "Removing default README..."

rm -f README.md

echo "Checking template folder..."

if [ ! -d "${WORKSPACE}/templates" ]; then
    echo "ERROR: templates folder not found!"
    echo "Expected location:"
    echo "${WORKSPACE}/templates"
    exit 1
fi

echo "Copying template..."

cp -a "${WORKSPACE}/templates/." .

echo "Files after copy:"

ls -la

echo "Git status..."

git status

git config user.name "Azure DevOps Bootstrapper"
git config user.email "bootstrapper@local"

git add .

if git diff --cached --quiet; then
    echo "No changes detected."
else
    echo "Creating initial commit..."

    git commit -m "Initial project structure"

    echo "Pushing..."

    git push origin main
fi

echo "Cleaning up..."

cd /

rm -rf "${TMP_DIR}"

echo "======================================"
echo "Repository successfully populated."
echo "======================================"