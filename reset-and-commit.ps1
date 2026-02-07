# Remove all commit history and create a fresh initial commit.
# Run from repo root in PowerShell: .\reset-and-commit.ps1

Set-Location $PSScriptRoot

# Create orphan branch (no history)
git checkout --orphan new_main

# Stage all files
git add -A

# Initial commit
git commit -m "Initial commit: EduMorph RAG - topic workspaces, flashcards, quizzes, AI Tutor"

# Replace main with this single commit
git branch -D main -ErrorAction SilentlyContinue
git branch -m main

Write-Host "Done. History reset. Push with: git push --force origin main"
