#!/bin/bash

# 1. Accept argument or default to current directory
REPO_PATH="${1:-.}"

# 2. Check if the path contains a .git/ folder
if [ ! -d "$REPO_PATH/.git" ]; then
    echo "Error: '$REPO_PATH' is not a Git repository."
    exit 1
fi

# Navigate to the target repository
cd "$REPO_PATH" || exit 1

# 3. Print Git information
echo "Git Repository Summary for: $REPO_PATH"
echo "----------------------------------------"
echo "Current branch:"
git branch --show-current

echo -e "\nLast 5 commit messages:"
git log --oneline -5

echo -e "\nNumber of uncommitted changes:"
git status --short | wc -l

# 4. Print Done
echo "----------------------------------------"
echo "Done."
