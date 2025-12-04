@echo off
echo ========================================
echo GitHub Push Verification Script
echo ========================================
echo.

echo Step 1: Checking Git Status...
git status
echo.

echo Step 2: Checking Remote Configuration...
git remote -v
echo.

echo Step 3: Checking Staged Files...
git status --short
echo.

echo Step 4: Checking Recent Commits...
git log --oneline -3
echo.

echo Step 5: Attempting to Push...
echo (You may be prompted for GitHub credentials)
git push -u origin main
echo.

echo ========================================
echo Script Complete
echo ========================================
pause

