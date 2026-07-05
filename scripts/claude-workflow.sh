#!/bin/bash
# ================================================================
# claude-workflow.sh — Full production git workflow script
# Claude reads CLAUDE.md for context, then runs this script
#
# Usage:
#   bash scripts/claude-workflow.sh feat "add square root function"
#   bash scripts/claude-workflow.sh fix  "handle negative numbers"
#   bash scripts/claude-workflow.sh chore "update dependencies"
# ================================================================

TYPE=$1       # commit type: feat, fix, chore, test, docs
MESSAGE=$2    # commit message

# --- Validate inputs ---
if [ -z "$TYPE" ] || [ -z "$MESSAGE" ]; then
  echo "Usage: bash scripts/claude-workflow.sh <type> <message>"
  echo "Types: feat | fix | chore | test | docs"
  exit 1
fi

FULL_MSG="$TYPE: $MESSAGE"
BRANCH="$TYPE/$(echo $MESSAGE | tr ' ' '-' | tr '[:upper:]' '[:lower:]')"

echo "================================================"
echo " Claude Git Workflow"
echo " Branch  : $BRANCH"
echo " Commit  : $FULL_MSG"
echo "================================================"
echo ""

# Step 1: Run tests first — never commit broken code
echo "[1/6] Running tests..."
npm test
if [ $? -ne 0 ]; then
  echo ""
  echo "FAILED: Tests did not pass. Fix errors before committing."
  exit 1
fi
echo "Tests passed."

# Step 2: Create a feature branch
echo ""
echo "[2/6] Creating branch: $BRANCH"
git checkout -b "$BRANCH"

# Step 3: Stage all changes
echo ""
echo "[3/6] Staging changes..."
git add -A
git status

# Step 4: Commit with formatted message
echo ""
echo "[4/6] Committing: '$FULL_MSG'"
git commit -m "$FULL_MSG"

# Step 5: Push the branch
echo ""
echo "[5/6] Pushing branch to GitHub..."
git push origin "$BRANCH"

# Step 6: Print PR link
echo ""
echo "[6/6] Open this URL to create a Pull Request:"
echo "  https://github.com/harshita-bamniya/Git-demo/compare/$BRANCH"
echo ""
echo "Done! CI will run automatically on your PR."
