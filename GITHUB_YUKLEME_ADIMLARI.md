# GitHub'a Yükleme - Emir785 Hesabı İçin

## 🎯 GitHub Hesabınız: Emir785
## 📦 Repository Adı: nilüferhackathon
## 🔗 Repository URL: https://github.com/Emir785/nilüferhackathon

---

## Yöntem 1: GitHub Desktop (ÖNERİLEN - En Kolay) ⭐

### Adım 1: GitHub Desktop Kurulumu
1. https://desktop.github.com/ adresinden GitHub Desktop'ı indirin
2. Kurulumu tamamlayın
3. GitHub hesabınızla giriş yapın (Emir785)

### Adım 2: Repository'yi Ekleme
1. GitHub Desktop'ı açın
2. `File` > `Add Local Repository` seçin
3. Bu klasörü seçin: `C:\Users\ASUS\Desktop\belediye_doluluk_projesi -`
4. `Add repository` butonuna tıklayın

### Adım 3: GitHub'a Yayınlama
1. `Publish repository` butonuna tıklayın (sağ üstte)
2. Repository name: **`nilüferhackathon`** (tam olarak bu isim)
3. Description (opsiyonel): "Nilüfer Belediyesi Doluluk Takip Projesi"
4. `Keep this code private` seçeneğini istediğiniz gibi ayarlayın
5. `Publish repository` butonuna tıklayın

✅ **Tamamlandı!** Repository'niz şu adreste olacak:
**https://github.com/Emir785/nilüferhackathon**

---

## Yöntem 2: Git Komut Satırı

### Adım 1: Git Kurulumu
1. https://git-scm.com/download/win adresinden Git'i indirin
2. Kurulumu tamamlayın (varsayılan ayarlarla devam edebilirsiniz)
3. Bilgisayarınızı yeniden başlatın (gerekirse)

### Adım 2: PowerShell'i Açın
1. Windows tuşu + X
2. `Windows PowerShell` veya `Terminal` seçin
3. Proje klasörüne gidin:
```powershell
cd "C:\Users\ASUS\Desktop\belediye_doluluk_projesi -"
```

### Adım 3: Git Repository'sini Başlatın
```powershell
git init
git add .
git commit -m "Initial commit: Nilüfer Belediyesi Doluluk Takip Projesi"
```

### Adım 4: GitHub'da Repository Oluşturun
1. Tarayıcınızda https://github.com/new adresine gidin
2. Repository name: **`nilüferhackathon`**
3. Description: "Nilüfer Belediyesi Doluluk Takip Projesi"
4. Public veya Private seçin
5. **ÖNEMLİ:** "Initialize this repository with a README" seçeneğini **İŞARETLEMEYİN**
6. `Create repository` butonuna tıklayın

### Adım 5: Yerel Repository'yi GitHub'a Bağlayın
PowerShell'de aşağıdaki komutları çalıştırın:

```powershell
git remote add origin https://github.com/Emir785/nilüferhackathon.git
git branch -M main
git push -u origin main
```

**Not:** İlk push işlemi sırasında GitHub kullanıcı adı ve şifreniz istenebilir. 
Eğer 2FA (İki Faktörlü Doğrulama) aktifse, Personal Access Token kullanmanız gerekir.

---

## 🔐 Personal Access Token (2FA Aktifse)

Eğer şifre ile giriş yapamıyorsanız:

1. GitHub'a giriş yapın: https://github.com/settings/tokens
2. `Generate new token` > `Generate new token (classic)` seçin
3. Token'a bir isim verin (örn: "nilüferhackathon")
4. `repo` seçeneğini işaretleyin
5. `Generate token` butonuna tıklayın
6. Token'ı kopyalayın (bir daha gösterilmeyecek!)
7. Push işlemi sırasında şifre yerine bu token'ı kullanın

---

## ✅ Kontrol

Repository başarıyla yüklendikten sonra:
- **https://github.com/Emir785/nilüferhackathon** adresinden erişebilirsiniz
- Tüm dosyaların yüklendiğini kontrol edin
- README.md dosyasının düzgün göründüğünü kontrol edin

---

## 🆘 Sorun Giderme

**"Git yüklü değil" hatası:**
- Git'i https://git-scm.com/download/win adresinden indirin ve kurun

**"Remote origin already exists" hatası:**
```powershell
git remote remove origin
git remote add origin https://github.com/Emir785/nilüferhackathon.git
```

**"Authentication failed" hatası:**
- Personal Access Token kullanın (yukarıdaki talimatlara bakın)

**"Repository already exists" hatası:**
- GitHub'da zaten `nilüferhackathon` adında bir repository var
- Farklı bir isim kullanın veya mevcut repository'yi silin


