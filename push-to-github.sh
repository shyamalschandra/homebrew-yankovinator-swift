#!/bin/bash
# Script to push Homebrew tap to GitHub
# Make sure you've created the repository at:
# https://github.com/shyamalschandra/homebrew-yankovinator-swift

set -e

echo "🚀 Pushing Homebrew tap to GitHub..."

# Check if remote exists
if ! git remote get-url origin &>/dev/null; then
    echo "📡 Adding remote origin..."
    git remote add origin https://github.com/shyamalschandra/homebrew-yankovinator-swift.git
fi

# Ensure we're on main branch
git branch -M main

# Push to GitHub
echo "⬆️  Pushing to GitHub..."
git push -u origin main

echo "✅ Successfully pushed to GitHub!"
echo ""
echo "📦 Your tap is now available at:"
echo "   https://github.com/shyamalschandra/homebrew-yankovinator-swift"
echo ""
echo "🔧 Users can now install with:"
echo "   brew tap shyamalschandra/yankovinator-swift"
echo "   brew install yankovinator-swift"
