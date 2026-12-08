#!/usr/bin/env bash
# Imposta i secret deploy su curaxedev/curaxe (serve gh auth con permesso secrets).
# Uso:
#   export DEPLOY_SSH_HOST=... DEPLOY_SSH_USER=... DEPLOY_SSH_PORT=65002
#   export DEPLOY_API_PATH=/home/USER/curaxe/federicoandreoli-api
#   export DEPLOY_WEB_PATH=/home/USER/domains/curaxe.it/public_html
#   export DEPLOY_SSH_KEY_FILE=$HOME/.ssh/curaxe_deploy
#   bash scripts/setup-github-deploy-secrets.sh
set -euo pipefail
REPO="${REPO:-BackSoftwareJR/bk-curaxe}"
KEY_FILE="${DEPLOY_SSH_KEY_FILE:-$HOME/.ssh/curaxe_deploy}"

: "${DEPLOY_SSH_HOST:?}"
: "${DEPLOY_SSH_USER:?}"
: "${DEPLOY_SSH_PORT:?}"
: "${DEPLOY_API_PATH:?}"
: "${DEPLOY_WEB_PATH:?}"
test -f "$KEY_FILE" || { echo "Missing private key: $KEY_FILE"; exit 1; }

gh secret set DEPLOY_SSH_HOST -R "$REPO" -b "$DEPLOY_SSH_HOST"
gh secret set DEPLOY_SSH_USER -R "$REPO" -b "$DEPLOY_SSH_USER"
gh secret set DEPLOY_SSH_PORT -R "$REPO" -b "$DEPLOY_SSH_PORT"
gh secret set DEPLOY_API_PATH -R "$REPO" -b "$DEPLOY_API_PATH"
gh secret set DEPLOY_WEB_PATH -R "$REPO" -b "$DEPLOY_WEB_PATH"
gh secret set DEPLOY_SSH_KEY -R "$REPO" < "$KEY_FILE"
echo "Secrets OK on $REPO"
gh secret list -R "$REPO"
