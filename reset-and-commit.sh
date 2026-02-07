#!/bin/bash
# Remove all commit history and create a fresh initial commit.
# Run from repo root: bash reset-and-commit.sh

set -e
cd "$(dirname "$0")"

# Remove the ref to current history (keep all files)
rm -rf .git/refs/original 2>/dev/null || true
git reflog expire --expire=now --all 2>/dev/null || true
git gc --prune=now --aggressive 2>/dev/null || true

# Create orphan branch (no history), add all, commit
git checkout --orphan new_main
git add -A
git commit -m "Initial commit: EduMorph RAG - topic workspaces, flashcards, quizzes, AI Tutor"

# Replace main with this single commit
git branch -D main 2>/dev/null || true
git branch -m main

echo "Done. History reset. Push with: git push --force origin main"
