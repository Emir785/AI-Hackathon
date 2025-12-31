# GitHub'a Yükleme Talimatları

## 🚀 Hızlı Başlangıç

### Yöntem 1: GitHub Desktop (En Kolay) ⭐ ÖNERİLEN

1. **GitHub Desktop'ı İndirin ve Kurun**
   - https://desktop.github.com/ adresinden indirin
   - Kurulumu tamamlayın ve GitHub hesabınızla giriş yapın

2. **Repository'yi Ekleyin**
   - GitHub Desktop'ı açın
   - `File` > `Add Local Repository` seçin
   - Bu proje klasörünü seçin: `C:\Users\ASUS\Desktop\belediye_doluluk_projesi -`

3. **GitHub'a Yayınlayın**
   - `Publish repository` butonuna tıklayın
   - Repository name: **`nilüferhackathon`** (tam olarak bu isim)
   - Description (opsiyonel): "Nilüfer Belediyesi Doluluk Takip Projesi"
   - `Keep this code private` seçeneğini istediğiniz gibi ayarlayın
   - `Publish repository` butonuna tıklayın

✅ **Tamamlandı!** Repository'niz GitHub'da hazır.

---

### Yöntem 2: Git Komut Satırı

#### Adım 1: Git Kurulumu
Git yüklü değilse:
- https://git-scm.com/download/win adresinden indirin
- Kurulumu tamamlayın

#### Adım 2: Repository Hazırlama
PowerShell veya Command Prompt'u açın ve proje klasörüne gidin:

```powershell
cd "C:\Users\ASUS\Desktop\belediye_doluluk_projesi -"
```

**Veya hazır script'i çalıştırın:**
- Windows'ta: `setup_github.bat` dosyasına çift tıklayın
- PowerShell'de: `.\setup_github.ps1` komutunu çalıştırın

#### Adım 3: GitHub'da Repository Oluşturma
1. https://github.com/new adresine gidin
2. Repository name: **`nilüferhackathon`**
3. Description: "Nilüfer Belediyesi Doluluk Takip Projesi"
4. Public veya Private seçin
5. **ÖNEMLİ:** "Initialize this repository with a README" seçeneğini **İŞARETLEMEYİN**
6. `Create repository` butonuna tıklayın

#### Adım 4: Yerel Repository'yi GitHub'a Bağlama
GitHub'da repository oluşturduktan sonra, aşağıdaki komutları çalıştırın:

```bash
# GitHub kullanıcı adınızı değiştirin!
git remote add origin https://github.com/KULLANICI_ADINIZ/nilüferhackathon.git
git branch -M main
git push -u origin main
```

**Örnek:**
```bash
git remote add origin https://github.com/ahmet123/nilüferhackathon.git
git branch -M main
git push -u origin main
```

---

## 📝 Notlar

- Repository adı tam olarak **`nilüferhackathon`** olmalı (Türkçe karakterler dahil)
- İlk push işlemi sırasında GitHub kullanıcı adı ve şifreniz istenebilir
- Eğer 2FA (İki Faktörlü Doğrulama) aktifse, Personal Access Token kullanmanız gerekebilir

## 🔐 Personal Access Token (Gerekirse)

Eğer şifre ile giriş yapamıyorsanız:

1. GitHub > Settings > Developer settings > Personal access tokens > Tokens (classic)
2. "Generate new token" > "Generate new token (classic)"
3. İzinleri seçin (en azından `repo` seçeneğini işaretleyin)
4. Token'ı kopyalayın ve şifre yerine kullanın

## ✅ Kontrol

Repository başarıyla yüklendikten sonra:
- https://github.com/KULLANICI_ADINIZ/nilüferhackathon adresinden erişebilirsiniz
- Tüm dosyaların yüklendiğini kontrol edin

## 🆘 Sorun Giderme

**"Git yüklü değil" hatası:**
- Git'i https://git-scm.com/download/win adresinden indirin

**"Remote origin already exists" hatası:**
```bash
git remote remove origin
git remote add origin https://github.com/KULLANICI_ADINIZ/nilüferhackathon.git
```

**"Authentication failed" hatası:**
- Personal Access Token kullanın (yukarıdaki talimatlara bakın)


