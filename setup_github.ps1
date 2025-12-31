# GitHub Repository Setup Script
# Bu script projeyi GitHub'a yüklemek için gerekli komutları çalıştırır

Write-Host "GitHub Repository Kurulumu Başlatılıyor..." -ForegroundColor Green

# Git'in yüklü olup olmadığını kontrol et
try {
    $gitVersion = git --version
    Write-Host "Git bulundu: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "HATA: Git yüklü değil!" -ForegroundColor Red
    Write-Host "Lütfen önce Git'i yükleyin: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Veya GitHub Desktop kullanın: https://desktop.github.com/" -ForegroundColor Yellow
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

# Tüm dosyaları ekle
Write-Host "`nDosyalar ekleniyor..." -ForegroundColor Yellow
git add .

# İlk commit
Write-Host "`nİlk commit oluşturuluyor..." -ForegroundColor Yellow
git commit -m "Initial commit: Nilüfer Belediyesi Doluluk Takip Projesi"

Write-Host "`n✅ Yerel Git repository hazır!" -ForegroundColor Green
Write-Host "`nŞimdi GitHub'da repository oluşturmanız gerekiyor:" -ForegroundColor Yellow
Write-Host "1. https://github.com/new adresine gidin" -ForegroundColor Cyan
Write-Host "2. Repository adını 'nilüferhackathon' olarak girin" -ForegroundColor Cyan
Write-Host "3. 'Create repository' butonuna tıklayın" -ForegroundColor Cyan
Write-Host "4. Aşağıdaki komutları çalıştırın:" -ForegroundColor Cyan
Write-Host "`n   git remote add origin https://github.com/Emir785/nilüferhackathon.git" -ForegroundColor White
Write-Host "   git branch -M main" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor White
Write-Host "`nGitHub Hesabınız: Emir785" -ForegroundColor Green
Write-Host "Repository URL: https://github.com/Emir785/nilüferhackathon" -ForegroundColor Green

