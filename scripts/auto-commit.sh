#!/bin/bash
# =============================================================
# auto-commit.sh — Claude-powered git automation script
# Usage: bash scripts/auto-commit.sh
# =============================================================

echo "=== Claude Git Automation Script ==="
echo ""

# Step 1: Show current status
echo "[1/5] Checking git status..."
git status

echo ""
echo "[2/5] Showing what changed (diff)..."
git diff

# Step 2: Stage all changes
echo ""
echo "[3/5] Staging all changes..."
git add -A

# Step 3: Ask Claude to generate a commit message
# In practice you'd call: claude "read the git diff and write a commit message"
# For this demo, we prompt the user
echo ""
echo "[4/5] Generating commit message..."
echo "      (In real use, Claude reads the diff and writes this automatically)"
echo ""

# If a message was passed as argument, use it; otherwise prompt
if [ -n "$1" ]; then
  COMMIT_MSG="$1"
else
  read -p "Enter commit message (or press Enter to let Claude generate): " COMMIT_MSG
  if [ -z "$COMMIT_MSG" ]; then
    COMMIT_MSG="chore: auto-commit via Claude automation script"
  fi
fi

# Step 4: Commit
echo ""
echo "[5/5] Committing with message: '$COMMIT_MSG'"
git commit -m "$COMMIT_MSG"

# Step 5: Push to remote
echo ""
echo "Pushing to remote (origin main)..."
git push origin main

echo ""
echo "Done! Your changes are live on GitHub."
echo "GitHub Actions will now run your CI/CD pipeline automatically."
