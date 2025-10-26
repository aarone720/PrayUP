# GitHub Setup Guide for PrayUP

This guide walks you through connecting your PrayUP project to GitHub.

## Prerequisites

- GitHub account ([github.com](https://github.com))
- Git installed on your Mac
- SSH key configured (or use HTTPS)

## Step 1: Verify Git Installation

Open Terminal and run:

```bash
git --version
```

Should output: `git version X.X.X`

## Step 2: Fix Xcode Command Line Tools (If Needed)

If you get errors related to `xcrun`, run:

```bash
xcode-select --install
```

Or if you have Xcode installed:

```bash
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
```

Then verify:

```bash
which git
xcode-select -p
```

## Step 3: Configure Git

Set your name and email:

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

Verify:

```bash
git config --global --list
```

## Step 4: Set Up SSH Key (Recommended)

### Generate SSH Key

```bash
ssh-keygen -t ed25519 -C "your.email@example.com"
```

Press Enter for prompts (or set a passphrase for security).

### Add SSH Key to GitHub

1. Copy your public key:
```bash
cat ~/.ssh/id_ed25519.pub
```

2. Go to [GitHub Settings > SSH Keys](https://github.com/settings/keys)
3. Click "New SSH key"
4. Paste the key
5. Click "Add SSH key"

### Test SSH Connection

```bash
ssh -T git@github.com
```

Should output: "Hi YOUR_USERNAME! You've successfully authenticated..."

## Step 5: Initialize Local Git Repository

Navigate to your project:

```bash
cd /Users/Aaron/Documents/Supervibes/PrayUP
```

Initialize git:

```bash
git init
```

Verify the .gitignore file is in place:

```bash
cat .gitignore
```

Check git status:

```bash
git status
```

## Step 6: Create GitHub Repository

1. Go to [GitHub.com/new](https://github.com/new)
2. Repository name: `PrayUP`
3. Description: "🙏 A social prayer app with Twitter-like UI for sharing and supporting prayers"
4. Choose visibility:
   - **Public** - Open source, visible to everyone
   - **Private** - Only you can see it
5. **Don't** initialize with README, .gitignore, or license (we have these locally)
6. Click "Create repository"

## Step 7: Add Remote and Push Code

Copy the SSH URL from your new GitHub repo (looks like `git@github.com:YOUR_USERNAME/PrayUP.git`)

Then run:

```bash
cd /Users/Aaron/Documents/Supervibes/PrayUP

# Add the remote
git remote add origin git@github.com:YOUR_USERNAME/PrayUP.git

# Rename branch to main (if not already)
git branch -M main

# Stage all files
git add .

# Create initial commit
git commit -m "Initial commit: PrayUP prayer app with Firebase setup"

# Push to GitHub
git push -u origin main
```

## Step 8: Verify on GitHub

1. Go to your GitHub repository
2. You should see all your files
3. Click on commits to see your commit history

## Step 9: Create GitHub Branches for Features

For collaborative development, use branches:

```bash
# Create a new feature branch
git checkout -b feature/prayer-feed

# Make changes, then commit
git add .
git commit -m "feat: add prayer feed with boost/repray interactions"

# Push branch to GitHub
git push -u origin feature/prayer-feed

# On GitHub, create a Pull Request to merge back to main
```

## Step 10: Protect Main Branch (Recommended)

1. Go to your GitHub repository
2. Click "Settings" > "Branches"
3. Click "Add rule"
4. Pattern: `main`
5. Enable "Require pull request reviews before merging"
6. Enable "Require status checks to pass before merging"
7. Click "Create"

## Useful Git Commands

### Daily Workflow

```bash
# Check what changed
git status

# Stage specific files
git add path/to/file.swift

# Stage all changes
git add .

# Commit with a message
git commit -m "feat: add new feature"

# Push to GitHub
git push

# Pull latest changes
git pull

# View commit history
git log --oneline

# Create a new branch
git checkout -b feature/my-feature

# Switch to a branch
git checkout main

# Merge a branch
git merge feature/my-feature

# Delete a branch
git branch -d feature/my-feature
```

### Undoing Changes

```bash
# Undo unstaged changes in a file
git checkout -- filename.swift

# Unstage a file
git reset filename.swift

# Undo the last commit (keep changes)
git reset --soft HEAD~1

# Undo the last commit (discard changes)
git reset --hard HEAD~1
```

## GitHub Collaboration

### Fork & Pull Request Workflow

If working on an open-source project:

1. Fork the project on GitHub
2. Clone your fork: `git clone git@github.com:YOUR_USERNAME/PrayUP.git`
3. Create a feature branch
4. Make changes and commit
5. Push to your fork
6. Create a Pull Request on the original project

### Code Review Checklist

Before pushing to main:

- [ ] Code follows project style guide
- [ ] All tests pass locally
- [ ] No sensitive data (API keys, secrets) in commits
- [ ] Commit messages are descriptive
- [ ] Related files are organized logically

## GitHub Actions (CI/CD)

### Optional: Auto-test on Push

Create `.github/workflows/test.yml`:

```yaml
name: Tests
on: [push, pull_request]
jobs:
  test:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v3
      - name: Run tests
        run: xcodebuild test -scheme PrayUP
```

## Troubleshooting

### "Permission denied (publickey)"

```bash
# Check SSH connection
ssh -T git@github.com

# Or use HTTPS instead
git remote set-url origin https://github.com/YOUR_USERNAME/PrayUP.git
```

### "fatal: not a git repository"

```bash
# Make sure you're in the project directory
cd /Users/Aaron/Documents/Supervibes/PrayUP

# Re-initialize if needed
git init
```

### "fatal: The current branch main has no upstream branch"

```bash
# First time pushing a branch
git push -u origin main

# Or set upstream for existing branch
git branch --set-upstream-to=origin/main main
```

## Resources

- [GitHub Documentation](https://docs.github.com)
- [Git Documentation](https://git-scm.com/doc)
- [GitHub SSH Setup](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)
- [GitHub Flow Guide](https://guides.github.com/introduction/flow/)

## Next Steps

1. **Invite Collaborators** (if working with a team):
   - Go to Settings > Collaborators
   - Add team members' GitHub usernames

2. **Set Up GitHub Projects** for task tracking

3. **Enable GitHub Discussions** for community chat

4. **Add GitHub Sponsors** badge (optional)

5. **Create a README.md** for project documentation

## Support

For GitHub issues:
1. Check [GitHub Status](https://www.githubstatus.com)
2. Review [GitHub Documentation](https://docs.github.com)
3. Search [GitHub Discussions](https://github.com/discussions)
