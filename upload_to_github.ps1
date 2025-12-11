# Script to upload files to GitHub
# [UTF-8]

$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "Checking if Git is installed..." -ForegroundColor Yellow

# Check if Git is installed
$gitPaths = @(
    "git",
    "C:\Program Files\Git\bin\git.exe",
    "C:\Program Files (x86)\Git\bin\git.exe",
    "$env:LOCALAPPDATA\Programs\Git\bin\git.exe"
)

$gitCmd = $null
foreach ($path in $gitPaths) {
    if ($path -eq "git") {
        try {
            $null = Get-Command git -ErrorAction Stop
            $gitCmd = "git"
            break
        } catch {
            continue
        }
    } else {
        if (Test-Path $path) {
            $gitCmd = $path
            break
        }
    }
}

if (-not $gitCmd) {
    Write-Host ""
    Write-Host "Error: Git is not installed on this computer!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "After installation, restart PowerShell and run this script again." -ForegroundColor Cyan
    exit 1
}

Write-Host "Git found! Continuing..." -ForegroundColor Green
Write-Host ""

# Repository URL
$repoUrl = "https://github.com/yaffah505-hash/-.git"

Write-Host "Initializing Git repository..." -ForegroundColor Yellow
& $gitCmd init

Write-Host ""
Write-Host "Adding all files..." -ForegroundColor Yellow
& $gitCmd add .

Write-Host ""
Write-Host "Creating commit..." -ForegroundColor Yellow
& $gitCmd commit -m "Initial commit: Add project files"

Write-Host ""
Write-Host "Adding remote repository..." -ForegroundColor Yellow
& $gitCmd remote add origin $repoUrl 2>$null
if ($LASTEXITCODE -ne 0) {
    # If remote already exists, update it
    & $gitCmd remote set-url origin $repoUrl
}

Write-Host ""
Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
Write-Host ""
Write-Host "Note: You may be prompted to enter your GitHub username and password" -ForegroundColor Cyan
Write-Host ""

& $gitCmd branch -M main
& $gitCmd push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "Success! Files uploaded to GitHub successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "You can view the files at: $repoUrl" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "Error pushing to GitHub." -ForegroundColor Red
    Write-Host ""
    Write-Host "Options:" -ForegroundColor Yellow
    Write-Host "1. Make sure you have permissions to the repository" -ForegroundColor Cyan
    Write-Host "2. Use Personal Access Token instead of password" -ForegroundColor Cyan
    Write-Host "3. Make sure the repository exists on GitHub" -ForegroundColor Cyan
}
