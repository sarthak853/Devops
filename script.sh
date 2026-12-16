#!/usr/bin/env bash
# Basic Git & GitHub commit/push automation script
# Usage:
#   ./script.sh "Your commit message"
#   ./script.sh "Initial commit" "https://github.com/username/repo.git"

set -euo pipefail

COMMIT_MSG="${1:-}"
REMOTE_URL="${2:-}"
DEFAULT_BRANCH="main"

# 1. Initialize Git repository if not already initialized
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "==> Initializing new Git repository..."
  git init
  git branch -M "$DEFAULT_BRANCH"
fi

CURRENT_BRANCH="$(git symbolic-ref --short HEAD 2>/dev/null || echo "$DEFAULT_BRANCH")"

# 2. Configure 'origin' remote if missing
if ! git remote get-url origin >/dev/null 2>&1; then
  if [ -z "$REMOTE_URL" ]; then
    read -rp "Enter GitHub repository URL (e.g. https://github.com/user/repo.git): " REMOTE_URL
  fi
  if [ -z "$REMOTE_URL" ]; then
    echo "Error: Remote URL is required when 'origin' is not set." >&2
    exit 1
  fi
  echo "==> Adding remote origin ($REMOTE_URL)..."
  git remote add origin "$REMOTE_URL"
fi

# 3. Check repository status
echo "==> Checking Git status..."
git status --short

# 4. Stage all changes
echo "==> Staging changes (git add .)..."
git add .

# 5. Exit early if nothing is staged
if git rev-parse --verify HEAD >/dev/null 2>&1; then
  if git diff --cached --quiet; then
    echo "Nothing to commit. Working tree is clean."
    exit 0
  fi
elif [ -z "$(git status --porcelain)" ]; then
  echo "Nothing to commit. Working tree is clean."
  exit 0
fi

# 6. Prompt for commit message if not supplied as argument
if [ -z "$COMMIT_MSG" ]; then
  read -rp "Enter commit message [Update project files]: " COMMIT_MSG
  COMMIT_MSG="${COMMIT_MSG:-Update project files}"
fi

# 7. Commit staged changes
echo "==> Committing changes..."
git commit -m "$COMMIT_MSG"

# 8. Push to GitHub
echo "==> Pushing to origin/$CURRENT_BRANCH..."
git push -u origin "$CURRENT_BRANCH"

echo "==> Done! Changes pushed to origin/$CURRENT_BRANCH."
