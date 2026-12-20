# evrimyasar.com

Tiyatro sanatçısı, yönetmen ve eğitmen **Evrim Yaşar** ile **Evrim Yaşar Hayatımız Tiyatro Derneği**'nin tanıtım sitesi. GitHub Pages üzerinde yayınlanacak, derleme gerektirmeyen statik bir sitedir.

## Yapı

```
index.html                 Tek sayfa site (Hakkında, Oyunlar, Eğitim, Dernek, Toplumsal Katkı, Takvim, Basın, İletişim)
404.html                   GitHub Pages hata sayfası
assets/css/style.css       Tüm stiller (renk paleti en üstte :root içinde)
assets/js/main.js          Menü, filtreler, sayaçlar, kaydırma animasyonları
assets/img/                Görseller
scripts/gorselleri-indir.ps1  Fotoğrafları kaynak siteden indirir
.nojekyll                  GitHub Pages'in Jekyll işlemesini kapatır
```

## Görseller

Fotoğraflar Aliağa Belediyesi haber arşivinden alındı. Yerel dosyalar yoksa site, görselleri doğrudan kaynak adresten gösterir. Yayından önce yerel kopyaları indirin:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\gorselleri-indir.ps1
```

Kullanım izni için Aliağa Belediyesi ile teyitleşmeniz ve mümkünse Evrim Yaşar'ın kendi arşivinden yüksek çözünürlüklü fotoğraflar eklemeniz önerilir.

## Yayından önce teyit edilecek bilgiler

- Hanegiller'in ilk sahnelendiği yıl (2024 olarak yazıldı, haberde "iki yıl önce" deniyor)
- Hay Hay Turizm'in sezonu ve tarihleri
- Turta, Şanslı ve 4 Köşe oyunlarının açıklamaları
- Gönüllü yardım faaliyetlerinin somut örnekleri
- Etkinlik takvimindeki tarihler
- İletişim e-posta adresi (formda `iletisim@evrimyasar.com` yer tutucu olarak duruyor)

## GitHub Pages'te yayınlama

1. Bu klasörü bir GitHub deposuna gönderin.
2. Depo **Settings → Pages** bölümünde kaynak olarak `main` dalı ve `/ (root)` klasörünü seçin.
3. Alan adı için aynı sayfada **Custom domain** alanına `evrimyasar.com` yazın (GitHub otomatik bir `CNAME` dosyası oluşturur) ve alan adının DNS kayıtlarını GitHub Pages IP'lerine yönlendirin.
