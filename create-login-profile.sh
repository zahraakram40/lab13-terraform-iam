#!/usr/bin/env bash
set -euo pipefail

USERNAME="$1"

if aws iam get-login-profile --user-name "$USERNAME" > /dev/null 2>&1; then
  echo "Login profile already exists for $USERNAME. Skipping."
else
  echo "Creating login profile for $USERNAME"
  aws iam create-login-profile \
    --user-name "$USERNAME" \
    --password "$IAM_PASSWORD" \
    --password-reset-required
fi
