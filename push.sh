#!/bin/bash
cd "$(dirname "$0")"

# Initialize git if not already done
if [ ! -d ".git" ]; then
    echo "Initializing git repository..."
    git init
fi

# Add all files
echo "Adding files..."
git add .

# Commit
echo "Committing..."
git commit -m "Initial commit"

# Rename branch to main
git branch -M main

# Remove origin if it exists to avoid errors on re-run
git remote remove origin 2>/dev/null

# Add remote
echo "Adding remote origin..."
git remote add origin https://github.com/diwinjoshua123/diwinportfolio.git

# Push
echo "Pushing to GitHub..."
git push -u origin main

echo "Done!"
