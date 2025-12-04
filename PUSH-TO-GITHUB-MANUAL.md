# Manual Steps to Push to GitHub

Since automated push isn't working, please follow these steps manually in your terminal:

## Step 1: Open PowerShell or Command Prompt
Navigate to: `C:\Users\Eduar\OneDrive\Documents\Cursor\WebDesign`

## Step 2: Initialize Git (if not already done)
```bash
git init
```

## Step 3: Set Remote Repository
```bash
git remote remove origin
git remote add origin https://github.com/EduardoMGuillen/WebDesign-2026.git
```

## Step 4: Verify Remote
```bash
git remote -v
```
Should show: `https://github.com/EduardoMGuillen/WebDesign-2026.git`

## Step 5: Add All Files
```bash
git add -A
```

## Step 6: Check What Will Be Committed
```bash
git status
```
You should see all your files listed.

## Step 7: Commit
```bash
git commit -m "Initial commit: Add entire WebDesign project including MPL email templates"
```

## Step 8: Set Branch to Main
```bash
git branch -M main
```

## Step 9: Push to GitHub
```bash
git push -u origin main
```

**If you get an authentication error:**
- GitHub no longer accepts passwords. You need a Personal Access Token.
- Go to: https://github.com/settings/tokens
- Generate a new token with `repo` permissions
- Use the token as your password when prompted

## Alternative: Use GitHub CLI
If you have GitHub CLI installed:
```bash
gh auth login
git push -u origin main
```

