#!/bin/bash

set -ex

REPO_NAME="$(echo "$1" | xargs)"

ORG_NAME="${AZDO_ORG}"
PROJECT_NAME="${AZDO_PROJECT}"

WORKSPACE="$(pwd)"

echo "======================================"
echo "Repository Name : ${REPO_NAME}"
echo "Workspace       : ${WORKSPACE}"
echo "======================================"

TMP_DIR=$(mktemp -d)

cd "${TMP_DIR}"

echo "Cloning repository..."

git clone "https://user:${AZDO_PAT}@dev.azure.com/${ORG_NAME}/${PROJECT_NAME}/_git/${REPO_NAME}"

cd "${REPO_NAME}"

echo "Current branch after clone:"
git branch || true

git config user.name "Azure DevOps Bootstrapper"
git config user.email "bootstrapper@local"

# If the repository is empty, create the first branch.
if ! git rev-parse --verify HEAD >/dev/null 2>&1; then
    echo "Repository is empty. Creating initial main branch..."
    git checkout --orphan main
fi

echo "Removing default README..."
rm -f README.md

echo "Checking templates folder..."

if [ ! -d "${WORKSPACE}/templates" ]; then
    echo "ERROR: templates folder not found"
    exit 1
fi

echo "Copying template..."

cp -a "${WORKSPACE}/templates/." .

echo "Repository contents after copy:"
find .

git add .

echo "Git status:"
git status

if git diff --cached --quiet; then
    echo "No changes detected."
else
    git commit -m "Initial project structure"

    echo "Current branch:"
    git branch

    echo "Remote:"
    git remote -v

    echo "Last commit:"
    git log --oneline -1

    echo "Pushing..."

    git push -u origin HEAD:main
fi

cd /

rm -rf "${TMP_DIR}"

echo "Done."