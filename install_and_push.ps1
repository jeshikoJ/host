# ============================================================
#  install_and_push.ps1
#  Installs Git (if needed) and pushes "host cc" folder to:
#  https://github.com/jeshikoJ/host.git
#  Run as Administrator
# ============================================================

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git not found - installing via winget..." -ForegroundColor Yellow
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        winget install --id Git.Git -e --source winget -h
    } else {
        Write-Error "winget not available. Install Git from https://git-scm.com/download/win"
        exit 1
    }
} else {
    Write-Host "Git already installed." -ForegroundColor Cyan
}

$repoRoot = "C:\Users\Jeshiko\Downloads\CloudNexus\CloudNexus"
Set-Location -Path $repoRoot

git checkout main 2>$null
if ($LASTEXITCODE -ne 0) { git checkout -b main }

git add "host cc"
git commit -m "Add PowerShell script for local account rename & password change"

git remote add origin https://github.com/jeshikoJ/host.git 2>$null

Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
git push origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n? Push succeeded!" -ForegroundColor Green
    Write-Host "View at: https://github.com/jeshikoJ/host/tree/main/host%20cc"
} else {
    Write-Host "`n? Push failed. Check credentials or SSH setup." -ForegroundColor Red
}
