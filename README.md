# Nilüfer Belediyesi Doluluk Takip Projesi

Bu proje, Nilüfer Belediyesi sosyal tesislerinde (kütüphane, kafe vb.) doluluk oranını takip etmek için geliştirilmiştir. YOLOv8 modeli kullanılarak video akışlarından insan ve araç sayımı yapılmaktadır.

## Özellikler

- 🎥 Video akışından gerçek zamanlı insan sayımı
- 🚗 Araç takibi ve sayımı
- 📊 JSON formatında veri kaydı
- 🌐 Web arayüzü ile canlı doluluk takibi
- 📈 Giriş-çıkış farkı hesaplama

## Proje Yapısı

```
belediye_doluluk_projesi/
├── main_people.py      # İnsan sayımı için ana script
├── main_street.py      # Sokak/alan insan sayımı
├── main_car.py         # Araç sayımı
├── requirements.txt    # Python bağımlılıkları
├── data/              # JSON veri dosyaları
│   ├── main_people.json
│   └── main_street.json
└── web/               # Web arayüzü
    ├── index.html
    ├── home.html
    ├── map.html
    └── forecast.html
```

## Kurulum

1. Repository'yi klonlayın:
```bash
git clone https://github.com/kullaniciadi/nilüferhackathon.git
cd nilüferhackathon
```

2. Virtual environment oluşturun ve aktifleştirin:
```bash
python -m venv venv
# Windows
venv\Scripts\activate
# Linux/Mac
source venv/bin/activate
```

3. Bağımlılıkları yükleyin:
```bash
pip install -r requirements.txt
```

4. YOLOv8 modelini indirin (otomatik olarak ilk çalıştırmada indirilir):
   - Model dosyası `yolov8n.pt` otomatik olarak indirilecektir.

## Kullanım

### İnsan Sayımı (Kütüphane)
```bash
python main_people.py
```

### Sokak/Alan Sayımı
```bash
python main_street.py
```

### Araç Sayımı
```bash
python main_car.py
```

**Not:** Scriptlerde video dosya yollarını (`VIDEO_SOURCE`) kendi video dosyalarınıza göre güncelleyin.

## Web Arayüzü

Web arayüzünü görüntülemek için `web/index.html` dosyasını bir web tarayıcısında açın. Arayüz, `data/` klasöründeki JSON dosyalarını otomatik olarak okuyarak canlı doluluk bilgilerini gösterir.

## Veri Formatı

Her script, sonuçları JSON formatında `data/` klasörüne kaydeder:

```json
{
  "script": "main_people",
  "video_source": "2.mp4",
  "giren": 45,
  "cikan": 32,
  "fark": 13,
  "updated_at": "2024-01-15T10:30:00Z"
}
```

## Teknolojiler

- Python 3.10+
- OpenCV (cv2)
- Ultralytics YOLOv8
- PyTorch
- NumPy

## Lisans

Bu proje Nilüfer Belediyesi için geliştirilmiştir.

## Katkıda Bulunma

1. Fork edin
2. Feature branch oluşturun (`git checkout -b feature/amazing-feature`)
3. Commit edin (`git commit -m 'Add some amazing feature'`)
4. Push edin (`git push origin feature/amazing-feature`)
5. Pull Request açın

## İletişim

Sorularınız için issue açabilirsiniz.


