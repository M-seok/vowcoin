#!/bin/bash

set -e

if [ ! -d .git ]; then
  echo "Error: this script must be run from the repository root."
  exit 1
fi

if [ -n "$(git status --porcelain)" ]; then
  git add -A

  if [ -n "$1" ]; then
    commit_message="$1"
  else
    read -r -p "Commit message: " commit_message
  fi

  if [ -z "$commit_message" ]; then
    echo "Error: commit message is required."
    exit 1
  fi

  git commit -m "$commit_message"
  branch=$(git rev-parse --abbrev-ref HEAD)
  echo "Pushing branch '$branch' to origin..."
  git push origin "$branch"
  echo "Upload complete."
else
  echo "No local changes detected. Nothing to upload."
fi
