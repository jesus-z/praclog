#!/bin/bash

# Script to compare changes between branches
# Usage: ./compare-changes.sh main feature/new-branch

BASE_BRANCH=${1:-main}
HEAD_BRANCH=${2:-feature/new-branch}

echo "=========================================="
echo "Comparing $BASE_BRANCH ... $HEAD_BRANCH"
echo "=========================================="
echo ""

echo "📊 STATISTICS:"
git diff $BASE_BRANCH $HEAD_BRANCH --stat
echo ""

echo "📝 FILES CHANGED:"
git diff --name-status $BASE_BRANCH $HEAD_BRANCH | awk '{
  if ($1 == "A") status = "✅ Added"
  else if ($1 == "D") status = "❌ Deleted"
  else if ($1 == "M") status = "📝 Modified"
  else status = $1
  print status ": " $2
}'
echo ""

echo "🔍 FULL DIFF:"
git diff $BASE_BRANCH $HEAD_BRANCH
