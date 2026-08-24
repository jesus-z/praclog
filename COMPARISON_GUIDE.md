# Branch Comparison Guide

This guide explains how to compare changes between branches in the praclog repository.

## Automated Comparison

Every time you push to `main` or `feature/new-branch`, or open a PR:

1. **GitHub Actions** runs the comparison workflow (`.github/workflows/compare-branches.yml`)
2. **Artifacts** are generated:
   - `comparison-report.txt` - Summary of changes
   - `comparison-full.diff` - Full diff

## Manual Comparison

### Using the GitHub Web UI
Go to: https://github.com/jesus-z/praclog/compare/main...feature/new-branch

This shows:
- Files changed
- Lines added/deleted
- Full code diff

### Using Git CLI

```bash
# Show statistics
git diff main feature/new-branch --stat

# Show which files changed (A=Added, M=Modified, D=Deleted)
git diff --name-status main feature/new-branch

# Show full diff
git diff main feature/new-branch

# Show diff for specific file
git diff main feature/new-branch -- path/to/file.js

# Show only added/deleted files
git diff --diff-filter=A main feature/new-branch  # Added only
git diff --diff-filter=D main feature/new-branch  # Deleted only
git diff --diff-filter=M main feature/new-branch  # Modified only
```

### Using the comparison script

```bash
chmod +x .github/scripts/compare-changes.sh
./.github/scripts/compare-changes.sh main feature/new-branch
```

## What gets tracked?

✅ **Added files** - New files in feature branch
✅ **Modified files** - Changed files with line-by-line diff
✅ **Deleted files** - Files removed in feature branch
✅ **Commit history** - Who made changes and when

## PR Workflow

When you create a PR from `feature/new-branch` → `main`:
1. Comparison is automatically generated
2. A comment is posted showing the changes
3. Reviewers can see exactly what's different
4. Artifacts can be downloaded from Actions tab

---

**Last updated**: 2026-08-24
