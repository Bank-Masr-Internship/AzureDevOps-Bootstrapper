#!/bin/bash

set -e

REPO_NAME="$1"

ORG_NAME="${AZDO_ORG}"
PROJECT_NAME="${AZDO_PROJECT}"

echo "ORG_NAME=[$ORG_NAME]"
echo "PROJECT_NAME=[$PROJECT_NAME]"
echo "REPO_NAME=[$REPO_NAME]"

WORKDIR=$(mktemp -d)

cd "$WORKDIR"

git clone "https://${AZDO_USERNAME}:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${REPO_NAME}"

cd "$REPO_NAME"

git config user.name "Azure DevOps Bootstrapper"
git config user.email "bootstrapper@local"

git fetch origin
git checkout main

for branch in develop test staging production
do
    git checkout -b "$branch"
    git push origin "$branch"
    git checkout main
done

cd /

rm -rf "$WORKDIR"

echo "Branches created successfully."