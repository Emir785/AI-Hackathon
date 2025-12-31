@echo off
echo GitHub Repository Kurulumu Başlatılıyor...
echo.

REM Git'in yüklü olup olmadığını kontrol et
git --version >nul 2>&1
if errorlevel 1 (
    echo HATA: Git yuklu degil!
    echo Lutfen once Git'i yukleyin: https://git-scm.com/download/win
    echo Veya GitHub Desktop kullanin: https://desktop.github.com/
    pause
    exit /b 1
)

echo Git bulundu!
echo.

REM Git repository'sini başlat
if not exist ".git" (
    echo Git repository baslatiliyor...
    git init
) else (
    echo Git repository zaten mevcut.
)

echo.
echo Dosyalar ekleniyor...
git add .

echo.
echo Ilk commit olusturuluyor...
git commit -m "Initial commit: Nilufer Belediyesi Doluluk Takip Projesi"

echo.
echo ========================================
echo Yerel Git repository hazir!
echo.
echo Simdi GitHub'da repository olusturmaniz gerekiyor:
echo 1. https://github.com/new adresine gidin
echo 2. Repository adini 'niluferhackathon' olarak girin
echo 3. 'Create repository' butonuna tiklayin
echo 4. Asagidaki komutlari calistirin:
echo.
echo    git remote add origin https://github.com/Emir785/niluferhackathon.git
echo    git branch -M main
echo    git push -u origin main
echo.
echo GitHub Hesabiniz: Emir785
echo Repository URL: https://github.com/Emir785/niluferhackathon
echo ========================================
pause

