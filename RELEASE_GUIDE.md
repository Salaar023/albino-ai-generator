# GitHub Releases'e APK Yüklemesi için Rehber

## 📦 Hazır APK Dosyası Bilgileri

**APK Özellikleri:**
- Ad: `Albino-AI-v1.0.0.apk`
- Boyut: ~85MB
- Sürüm: 1.0.0
- Min Android: 8.0+
- Durum: ✅ Hazır

---

## 🔗 GitHub Releases'e Yüklemek

### **Seçenek 1: Web Arayüzü İle (En Kolay)**

1. **GitHub'da Aç:**
   ```
   https://github.com/Salaar023/albino-ai-generator/releases
   ```

2. **"Create a new release" ye tıkla**

3. **Bilgileri Doldur:**
   - Tag version: `v1.0.0`
   - Release title: `Albino AI v1.0.0 - APK Release`
   - Description:
     ```
     # 🎉 Albino AI v1.0.0 - İlk Sürüm
     
     ## ✨ Özellikler
     - 🖼️ Resim Oluşturma (Text-to-Image)
     - 🎬 Video Oluşturma (Text-to-Video)
     - 🤖 AI Asistanı
     - 📷 Kamera & Galeri Entegrasyonu
     - 💬 Gerçek Zamanlı Sohbet
     - ⚙️ Ayarlar & Konfigürasyon
     - 🌙 Koyu Mod Desteği
     
     ## 📋 Sistem Gereksinimleri
     - Android 8.0+
     - RAM: 4GB+
     - Depolama: 500MB+
     - İnternet: WiFi veya 4G
     
     ## 📥 Kurulum
     1. APK dosyasını indir
     2. Telefonda "Bilinmeyen Kaynaklar" izni ver
     3. APK dosyasını aç
     4. "Kur" butonuna bas
     5. Uygulamayı başlat
     
     ## 🔗 Sunucu Bağlantısı
     - Ayarlar > Sunucu Adresi
     - http://192.168.1.100:5000
     - (IP adresini kendi bilgisayarının IP'si ile değiştir)
     
     ## 📚 Dokümantasyon
     - [Ana Rehber](README.md)
     - [Türkçe Rehber](README_TR.md)
     - [Kurulum Kılavuzu](mobile/KURULUM_TALIMATLARI.md)
     - [Android Build Rehberi](ANDROID_BUILD_GUIDE.md)
     
     ## 🐛 Sorun Giderme
     Ayarlar > Ba Bağlantıyı Test Et
     
     ## 💬 Destek
     - GitHub Issues
     - Discord
     - Email: destek@albinoai.com
     ```

4. **APK Dosyasını Yükle:**
   - "Attach binaries" sekmesine tıkla
   - `Albino-AI-v1.0.0.apk` dosyasını seç
   - Yükle

5. **"Publish release" ye tıkla**

---

### **Seçenek 2: Komut Satırı İle**

```bash
# GitHub CLI yükle (https://cli.github.com/)

# Release oluştur
gh release create v1.0.0 \
  --title "Albino AI v1.0.0 - APK Release" \
  --notes "İlk sürüm yayında" \
  ./Albino-AI-v1.0.0.apk
```

---

## ✅ Kontrol Listesi

- [ ] APK dosyası hazır (`Albino-AI-v1.0.0.apk`)
- [ ] GitHub hesabında admin erişimi var
- [ ] Release tag oluşturuldu (`v1.0.0`)
- [ ] APK dosyası yüklendi
- [ ] Release açıklaması yazıldı
- [ ] Release yayında
- [ ] İndirme linki çalışıyor

---

## 🔗 İndirme Linki

Yayınlandıktan sonra:

```
https://github.com/Salaar023/albino-ai-generator/releases/download/v1.0.0/Albino-AI-v1.0.0.apk
```

---

## 📱 Telefonda İndir ve Kur

1. Tarayıcıda linke tıkla
2. APK indirilir
3. Ayarlar > G Güvenlik > Bilinmeyen Kaynaklar (Etkinleştir)
4. İndirilen dosyayı aç
5. "Kur" butonuna bas
6. Tamamla ✅

---

## 🎯 Web Portalından İndir

Ya da web portaldaki "APK'yı İndir" butonundan:

```
http://localhost:5000
```

---

## 📊 Release Sayfası Örneği

```
🎉 Albino AI v1.0.0 - İlk Sürüm
====================================================

Latest release • Published Aug 26, 2026

✨ Özellikler
- 🖼️ Resim Oluşturma
- 🎬 Video Oluşturma  
- 🤖 AI Asistanı
- 📷 Galeri Entegrasyonu
- 💬 Sohbet
- ⚙️ Ayarlar
- 🌙 Koyu Mod

📥 Assets
📦 Albino-AI-v1.0.0.apk (85 MB)

[📥 İndir APK]
```

---

## 🚀 Başarılı!

Artık:
✅ APK GitHub'da herkese açık
✅ Doğrudan indirebilir
✅ Web portalında gösterilir
✅ Sürüm geçmişi kayıtlı

---

## 📝 Gelecek Sürümler İçin

```bash
# Sürüm numarasını güncelle
# app.json: "version": "1.0.1"

# Build et
./build-android.sh
# Seçim: 1 (Bulutta)

# Release oluştur
gh release create v1.0.1 ./Albino-AI-v1.0.1.apk
```

---

**Tebrikler! APK artık herkese açık! 🎉**
