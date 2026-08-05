#!/bin/bash

set -ex

REPO_NAME="$(echo "$1" | xargs)"

ORG_NAME="BankMasrProject"
PROJECT_NAME="Bank_Masr"

WORKSPACE="$(pwd)"

echo "======================================"
echo "Repository : ${REPO_NAME}"
echo "======================================"

TMP_DIR=$(mktemp -d)
cd "${TMP_DIR}"

echo "Cloning repository..."

git clone "https://user:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${REPO_NAME}"

cd "${REPO_NAME}"

echo "Current branch:"
git branch --show-current

echo "Switching to main..."

git checkout main

echo "Removing README..."

rm -f README.md

echo "Copying template..."

cp -a "${WORKSPACE}/templates/." .

echo "Files copied:"
find .

git config user.name "Azure DevOps Bootstrapper"
git config user.email "bootstrapper@local"

git add .

git status

if git diff --cached --quiet
then
    echo "No changes."
else
    git commit -m "Initial project structure"

    echo "Pushing to main..."

    git push origin main
fi

cd /

rm -rf "${TMP_DIR}"

echo "Done."