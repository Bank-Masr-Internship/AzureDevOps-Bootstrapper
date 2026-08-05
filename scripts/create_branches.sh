#!/bin/bash

set -e

REPO_NAME="$1"

ORG_NAME="BankMasrProject"
PROJECT_NAME="Bank_Masr"

WORKDIR=$(mktemp -d)

cd "$WORKDIR"

git clone "https://${AZDO_USERNAME}:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${REPO_NAME}"

cd "$REPO_NAME"

git config user.name "Azure DevOps Bootstrapper"
git config user.email "bootstrapper@local"

for branch in develop test staging production
do
    git checkout -b "$branch"
    git push origin "$branch"
    git checkout main
done

cd ~

rm -rf "$WORKDIR"

echo "Branches created successfully."