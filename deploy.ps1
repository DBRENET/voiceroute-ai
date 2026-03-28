# VoiceRoute AI - Deploy to GitHub + Vercel
# Clic droit > Executer avec PowerShell

$GITHUB_USER = "dbrenet"
$REPO_NAME   = "VoiceRoute"
$REPO_URL    = "https://github.com/$GITHUB_USER/$REPO_NAME.git"

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  VoiceRoute AI - Deploiement GitHub" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# 0. Se placer dans le dossier du script
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ScriptDir
Write-Host "Dossier : $ScriptDir" -ForegroundColor Gray
Write-Host ""

# 1. Supprimer .git existant si besoin
if (Test-Path ".git") {
    Write-Host "Suppression ancien .git..." -ForegroundColor Yellow
    Remove-Item -Recurse -Force ".git"
    Write-Host "OK" -ForegroundColor Green
}

# 2. Init git
Write-Host "[1/4] Init git..." -ForegroundColor Green
git init
git config user.name  "David Brenet"
git config user.email "brenet.david@gmail.com"
git branch -M main
Write-Host ""

# 3. Commit
Write-Host "[2/4] Commit initial..." -ForegroundColor Green
git add .
git commit -m "Initial release - VoiceRoute AI v1.0"
Write-Host ""

# 4. Instructions creation repo GitHub
Write-Host "[3/4] Creer le repo sur GitHub" -ForegroundColor Green
Write-Host ""
Write-Host "  => Ouvre cette URL dans ton navigateur :" -ForegroundColor White
Write-Host "     https://github.com/new" -ForegroundColor Cyan
Write-Host ""
Write-Host "  - Repository name : $REPO_NAME" -ForegroundColor White
Write-Host "  - Visibility      : Public" -ForegroundColor White
Write-Host "  - NE PAS cocher  : Add a README file" -ForegroundColor White
Write-Host ""
Start-Process "https://github.com/new"
Write-Host "  Appuie sur ENTREE une fois le repo cree sur GitHub..."
Read-Host
Write-Host ""

# 5. Push
Write-Host "[4/4] Push vers GitHub..." -ForegroundColor Green
Write-Host "(une fenetre GitHub va peut-etre s'ouvrir pour te connecter)" -ForegroundColor Gray
git remote remove origin 2>$null
git remote add origin $REPO_URL
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "============================================" -ForegroundColor Green
    Write-Host "  Code en ligne sur GitHub !" -ForegroundColor Green
    Write-Host "  https://github.com/$GITHUB_USER/$REPO_NAME" -ForegroundColor Cyan
    Write-Host "============================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "  ETAPE SUIVANTE - Deployer sur Vercel :" -ForegroundColor White
    Write-Host "  1. Va sur https://vercel.com/new" -ForegroundColor Cyan
    Write-Host "  2. Continue with GitHub" -ForegroundColor White
    Write-Host "  3. Selectionne le repo $REPO_NAME" -ForegroundColor White
    Write-Host "  4. Clique Deploy (aucune config requise)" -ForegroundColor White
    Write-Host ""
    Start-Process "https://vercel.com/new"
} else {
    Write-Host ""
    Write-Host "Le push a echoue. Verifie que le repo $REPO_NAME existe bien sur GitHub." -ForegroundColor Red
}

Write-Host ""
Write-Host "Appuie sur ENTREE pour fermer..."
Read-Host
