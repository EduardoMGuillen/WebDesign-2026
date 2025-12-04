Write-Host "=== GitHub Push Diagnostic Script ===" -ForegroundColor Cyan
Write-Host ""

# Check if git is initialized
Write-Host "1. Checking Git Repository..." -ForegroundColor Yellow
if (Test-Path .git) {
    Write-Host "   [OK] Git repository exists" -ForegroundColor Green
} else {
    Write-Host "   [INIT] Initializing git repository..." -ForegroundColor Yellow
    git init
}

Write-Host ""

# Set remote
Write-Host "2. Setting Remote Repository..." -ForegroundColor Yellow
git remote remove origin 2>$null
git remote add origin https://github.com/EduardoMGuillen/WebDesign-2026.git
Write-Host "   Remote set to: https://github.com/EduardoMGuillen/WebDesign-2026.git" -ForegroundColor Green

Write-Host ""

# Check what files exist
Write-Host "3. Checking Files to Commit..." -ForegroundColor Yellow
git add -A
$stagedFiles = git status --short
if ($stagedFiles) {
    Write-Host "   Files staged for commit:" -ForegroundColor Green
    $stagedFiles | ForEach-Object { Write-Host "   $_" }
} else {
    Write-Host "   [WARNING] No files staged. Checking if already committed..." -ForegroundColor Yellow
    $commits = git log --oneline -1
    if ($commits) {
        Write-Host "   Recent commit: $commits" -ForegroundColor Green
    } else {
        Write-Host "   [ERROR] No commits found and no files staged!" -ForegroundColor Red
    }
}

Write-Host ""

# Commit if needed
Write-Host "4. Committing Changes..." -ForegroundColor Yellow
$uncommitted = git diff --cached --name-only
if ($uncommitted) {
    git commit -m "Initial commit: Add entire WebDesign project including MPL email templates"
    Write-Host "   [OK] Changes committed" -ForegroundColor Green
} else {
    Write-Host "   [INFO] No new changes to commit" -ForegroundColor Cyan
}

Write-Host ""

# Set branch
Write-Host "5. Setting Branch..." -ForegroundColor Yellow
git branch -M main
Write-Host "   [OK] Branch set to 'main'" -ForegroundColor Green

Write-Host ""

# Push
Write-Host "6. Pushing to GitHub..." -ForegroundColor Yellow
Write-Host "   (This may prompt for credentials)" -ForegroundColor Cyan
$pushOutput = git push -u origin main 2>&1
$exitCode = $LASTEXITCODE

if ($exitCode -eq 0) {
    Write-Host "   [SUCCESS] Push completed!" -ForegroundColor Green
} else {
    Write-Host "   [ERROR] Push failed with exit code: $exitCode" -ForegroundColor Red
    Write-Host "   Error output:" -ForegroundColor Red
    Write-Host $pushOutput -ForegroundColor Red
    Write-Host ""
    Write-Host "   Common issues:" -ForegroundColor Yellow
    Write-Host "   - Authentication required (use GitHub Personal Access Token)" -ForegroundColor Yellow
    Write-Host "   - Repository permissions" -ForegroundColor Yellow
    Write-Host "   - Network connectivity" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=== Diagnostic Complete ===" -ForegroundColor Cyan

