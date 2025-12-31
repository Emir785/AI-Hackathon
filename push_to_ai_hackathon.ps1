# AI-Hackathon Repository'sine Push Script
Write-Host "AI-Hackathon Repository'sine Yükleme Başlatılıyor..." -ForegroundColor Green

# Git'in yüklü olup olmadığını kontrol et
try {
    $gitVersion = git --version
    Write-Host "Git bulundu: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "HATA: Git yüklü değil!" -ForegroundColor Red
    Write-Host "Lütfen GitHub Desktop kullanın veya Git'i yükleyin: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

# Mevcut dizine git
$projectPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectPath

Write-Host "`nProje dizini: $projectPath" -ForegroundColor Cyan

# Git repository'sini başlat
if (-not (Test-Path ".git")) {
    Write-Host "`nGit repository başlatılıyor..." -ForegroundColor Yellow
    git init
} else {
    Write-Host "`nGit repository zaten mevcut." -ForegroundColor Green
}

# Remote'u kontrol et ve ayarla
$remoteExists = git remote get-url origin 2>$null
if ($remoteExists) {
    Write-Host "`nMevcut remote: $remoteExists" -ForegroundColor Yellow
    $change = Read-Host "Remote'u değiştirmek ister misiniz? (y/n)"
    if ($change -eq "y" -or $change -eq "Y") {
        git remote remove origin
        git remote add origin https://github.com/Emir785/AI-Hackathon.git
        Write-Host "Remote güncellendi!" -ForegroundColor Green
    }
} else {
    Write-Host "`nRemote ekleniyor..." -ForegroundColor Yellow
    git remote add origin https://github.com/Emir785/AI-Hackathon.git
}

# Tüm dosyaları ekle
Write-Host "`nDosyalar ekleniyor..." -ForegroundColor Yellow
git add .

# İlk commit
Write-Host "`nCommit oluşturuluyor..." -ForegroundColor Yellow
git commit -m "Initial commit: Nilüfer Belediyesi Doluluk Takip Projesi"

# Branch'i main olarak ayarla
Write-Host "`nBranch ayarlanıyor..." -ForegroundColor Yellow
git branch -M main

# Push et
Write-Host "`nGitHub'a push ediliyor..." -ForegroundColor Yellow
Write-Host "GitHub kullanıcı adı ve şifreniz istenebilir." -ForegroundColor Cyan
git push -u origin main

Write-Host "`n✅ TAMAMLANDI!" -ForegroundColor Green
Write-Host "Repository: https://github.com/Emir785/AI-Hackathon" -ForegroundColor Cyan

