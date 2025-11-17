# Setting Up the Homebrew Tap

This guide will help you set up the Homebrew tap repository on GitHub.

## Prerequisites

- Git installed
- GitHub account
- Homebrew installed (for testing)

## Steps to Create the Tap on GitHub

1. **Create a new repository on GitHub:**
   - Go to https://github.com/new
   - Repository name: `homebrew-yankovinator-swift`
   - Description: "Homebrew tap for Yankovinator-swift"
   - Make it **Public**
   - Do NOT initialize with README, .gitignore, or license (we already have these)

2. **Add the remote and push:**
   ```bash
   cd /Users/shyamalchandra/homebrew-yankovinator-swift
   git remote add origin https://github.com/shyamalschandra/homebrew-yankovinator-swift.git
   git branch -M main
   git push -u origin main
   ```

3. **Verify the tap works:**
   ```bash
   brew tap shyamalschandra/yankovinator-swift
   brew install yankovinator-swift
   ```

## Updating the Formula

When you update Yankovinator-swift and want to update the Homebrew formula:

1. Update the `revision` in `Formula/yankovinator-swift.rb` to the latest commit hash
2. Update the `version` if needed
3. Commit and push:
   ```bash
   git add Formula/yankovinator-swift.rb
   git commit -m "Update to version X.X.X"
   git push origin main
   ```

## Testing Locally

Before pushing, test the formula locally:

```bash
# Test the formula syntax
brew audit --strict Formula/yankovinator-swift.rb

# Test installation (dry run)
brew install --build-from-source Formula/yankovinator-swift.rb

# Test the installed binaries
brew test yankovinator-swift
```

## Formula Structure

The formula:
- Uses Swift Package Manager to automatically resolve dependencies
- Builds both `yankovinator` and `keyword-generator` executables
- Installs them to `/usr/local/bin` (or `/opt/homebrew/bin` on Apple Silicon)
- Includes tests to verify installation

## Dependencies

The formula automatically handles Swift Package Manager dependencies:
- `swift-argument-parser` (from: "1.3.0")
- `async-http-client` (from: "1.20.0")

These are resolved automatically during `swift build`.
