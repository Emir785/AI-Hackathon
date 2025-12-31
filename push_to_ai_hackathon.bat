@echo off
echo ========================================
echo AI-Hackathon Repository'sine Yukleme
echo ========================================
echo.

REM Git'in yuklu olup olmadigini kontrol et
git --version >nul 2>&1
if errorlevel 1 (
    echo HATA: Git yuklu degil!
    echo Lutfen GitHub Desktop kullanin veya Git'i yukleyin: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo Git bulundu!
echo.

REM Git repository'sini baslat
if not exist ".git" (
    echo Git repository baslatiliyor...
    git init
) else (
    echo Git repository zaten mevcut.
)

echo.
echo Remote ekleniyor...
git remote remove origin 2>nul
git remote add origin https://github.com/Emir785/AI-Hackathon.git

echo.
echo Dosyalar ekleniyor...
git add .

echo.
echo Commit olusturuluyor...
git commit -m "Initial commit: Nilufer Belediyesi Doluluk Takip Projesi"

echo.
echo Branch ayarlaniyor...
git branch -M main

echo.
echo GitHub'a push ediliyor...
echo GitHub kullanici adi ve sifreniz istenebilir.
git push -u origin main

echo.
echo ========================================
echo TAMAMLANDI!
echo Repository: https://github.com/Emir785/AI-Hackathon
echo ========================================
pause

