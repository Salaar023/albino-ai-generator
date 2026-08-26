# Albino AI Mobile - APK Kurulum Kılavuzu

## 📱 Hızlı Kurulum (Windows, Mac, Linux)

### Yöntem 1: APK Dosyasını Direkt İndir

1. **APK Dosyasını İndir**
   - GitHub Releases sayfasından en son `albino-ai-v1.0.0.apk` dosyasını indir
   - Veya çıktısı aşağıdaki komutu çalıştırarak oluştur

2. **Telefona Aktar**
   - APK dosyasını telefonunuza kopyala
   - Dosyayı açarak yükle

### Yöntem 2: Expo ile APK Oluşturma

#### Gereksinimler
- Node.js (v14+)
- npm veya yarn
- Expo CLI
- Hesap (opsiyonel)

#### Adımlar

```bash
# 1. Proje Klasörüne Git
cd mobile

# 2. Bağımlılıkları Kur
npm install

# 3. Expo CLI'yi Yükle (Global)
npm install -g eas-cli

# 4. Expo Hesabına Giriş (İsterse)
eas login

# 5. APK Oluştur (Çevrimiçi - Önerilen)
eas build --platform android --local

# Veya
npm run build-android
```

#### APK Dosyasını Bul
- Derleme tamamlandıktan sonra, APK dosyası şu yolda bulunur:
  - `./build/` klasörü veya
  - EAS web sitesi üzerinden indir

### Yöntem 3: Android Studio ile APK Oluşturma

```bash
# 1. Proje Klasörüne Git
cd mobile

# 2. Bağımlılıkları Kur
npm install

# 3. APK'yı Dışa Aktar
eas build --platform android --profile preview --type apk
```

## 📥 APK Yükleme (Telefonda)

### Android Telefonda Kurulum

1. **Bilinmeyen Kaynaklardan Yüklemeyi Etkinleştir**
   - Ayarlar > Güvenlik > Bilinmeyen Kaynaklar > Etkinleştir

2. **APK Dosyasını Aç**
   - File Manager veya Downloads klasöründen APK'yı bul
   - Dosyaya dokunarak yükle

3. **Yüklemeyi Onayla**
   - "Kur" butonuna bas
   - Kuruluma başlama bekleme

4. **Başlat**
   - Yükleme tamamlandıktan sonra "Aç" butonuna bas

## 🖥️ Sunucu Bağlantısı

### Lokal Ağda Sunucuya Bağlan

1. **Backend Sunucusu Çalıştır**
   ```bash
   cd ..
   python app/main.py
   ```

2. **IP Adresini Bul**
   ```bash
   # Windows
   ipconfig
   
   # Mac/Linux
   ifconfig
   ```
   IPv4 adresi örneğin: `192.168.1.100`

3. **Mobil Uygulamada Sunucu Ayarla**
   - Ayarlar (Settings) > Sunucu Adresi
   - Şu şekilde gir: `http://192.168.1.100:5000`
   - "Bağlantıyı Test Et" butonuna bas

## 🔧 Sorun Giderme

### APK Yüklenmiyor
**Çözüm:**
- Android sürümü 8.0+ olduğundan emin ol
- Yeterli depolama alanı kontrol et (min. 500MB)
- Bilinmeyen kaynakları etkinleştir

### Sunucuya Bağlanamıyor
**Çözüm:**
- Telefon ve bilgisayarın aynı WiFi ağında olduğunu kontrol et
- Sunucu IP adresinin doğru olduğunu doğrula
- Firewall kurallarını kontrol et
- Flask sunucusunun çalıştığını doğrula

### Kamera/Galeri Erişimi Reddedildi
**Çözüm:**
- Ayarlar > Uygulamalar > Albino AI > İzinler
- Kamera ve Depolama izinlerini ver

### Resim/Video Oluşturmada Hata
**Çözüm:**
- Sunucunun çalıştığından emin ol
- Sunucu loglarını kontrol et
- GPU kullanılabilir olduğundan emin ol (Ayarlar > GPU Hızlandırma)

## 📊 Sistem Gereksinimleri

### Telefon
- OS: Android 8.0+
- RAM: 4GB+ (6GB önerilir)
- Depolama: 500MB+
- İnternet: WiFi veya 4G

### Bilgisayar (Sunucu)
- CPU: Intel i7 veya AMD Ryzen 7
- GPU: NVIDIA RTX 2080 veya daha iyi
- RAM: 16GB+ (32GB önerilir)
- CUDA: 11.8+

## 🚀 İlk Kullanım

1. **Uygulamayı Aç**
   - Telefonda Albino AI ikonuna dokunarak aç

2. **Sunucuya Bağlan**
   - Ayarlar (Settings) > Bağlantıyı Test Et
   - Başarılı mesajı alana kadar bekle

3. **Resim Oluştur**
   - Resim Oluştur (Image Gen) sekmesine git
   - Açıklama yaz (örn: "Güzel bir manzara")
   - "✨ Resim Oluştur" butonuna bas

4. **Video Oluştur**
   - Video Oluştur (Video Gen) sekmesine git
   - Açıklama ve ayarları belirle
   - "🎬 Video Oluştur" butonuna bas

5. **Asistanla Sohbet Et**
   - AI Asistan (Chat) sekmesine git
   - Sorularınızı yazın
   - Cevapları alın ve içerik oluşturun

## 📚 Ek Kaynaklar

- [Expo Dokümantasyonu](https://docs.expo.dev/)
- [React Native Rehberi](https://reactnative.dev/)
- [EAS Build Kılavuzu](https://docs.expo.dev/build/introduction/)

## 💬 Destek

Sorularınız varsa:
- GitHub Issues açın
- Discord topluluğuna katılın
- Email gönderin: destek@albinoai.com

---

**Albino AI Mobile Uygulaması v1.0.0**
