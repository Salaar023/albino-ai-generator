# Albino AI - Android APK Oluşturma Rehberi

## 🚀 Hızlı Başlama

### Windows:
```batch
build-android.bat
```

### Mac/Linux:
```bash
chmod +x build-android.sh
./build-android.sh
```

---

## 📋 Seçenekler

### **1️⃣ Bulutta APK Oluştur (Önerilen)**

**Avantajları:**
- ✅ Hızlı (10-20 dakika)
- ✅ Bilgisayarında SDK'ya gerek yok
- ✅ Otomatik optimizasyon
- ✅ Cloud hizmetleri

**Gereksinimler:**
- Node.js
- npm
- Expo hesabı (ücretsiz: https://expo.dev)

**Adımlar:**
```bash
# 1. Scripti çalıştır
build-android.bat  # Windows
# veya
./build-android.sh  # Mac/Linux

# 2. Seçim yap: 1

# 3. Expo'ya giriş yap (ilk kez)
# eas login

# 4. APK indir (link verilecek)
```

---

### **2️⃣ Lokal Oluştur (Gelişmiş)**

**Gereksinimler:**
- ❌ Android SDK
- ❌ Java JDK (11+)
- ❌ ANDROID_HOME ortam değişkeni
- Node.js
- npm

**Kurulum (Mac):**
```bash
# Homebrew ile
brew install openjdk@11
brew install android-sdk

# Ortam değişkenini ayarla
export ANDROID_HOME=/usr/local/share/android-sdk
export PATH=$PATH:$ANDROID_HOME/tools:$ANDROID_HOME/platform-tools
```

**Kurulum (Windows):**
1. Android Studio indir: https://developer.android.com/studio
2. SDK'yı yükle (SDK Manager)
3. ANDROID_HOME'u ayarla:
   ```batch
   setx ANDROID_HOME "C:\Users\YourUser\AppData\Local\Android\Sdk"
   setx PATH "%PATH%;%ANDROID_HOME%\bin"
   ```
4. Bilgisayarı yeniden başlat

**Adımlar:**
```bash
# 1. Scripti çalıştır
./build-android.sh  # Mac/Linux
# veya
build-android.bat  # Windows

# 2. Seçim yap: 2

# 3. APK lokal olarak oluşturulacak
# ./Albino-AI.apk
```

---

### **3️⃣ Android Emülatörde Çalıştır**

**Gereksinimler:**
- Android Studio
- Emülatör kurulu ve açık
- Node.js, npm

**Adımlar:**
```bash
# 1. Android Studio'yu aç
# 2. Virtual Device Manager'da emülatör başlat
# 3. Scripti çalıştır ve seçim yap: 3
```

---

### **4️⃣ Fiziksel Android Cihazda Çalıştır**

**Gereksinimler:**
- Android telefon (USB Debugging açık)
- USB kablosu
- adb (Android Debug Bridge)

**Kurulum:**
```bash
# Mac
brew install android-platform-tools

# Linux
sudo apt-get install android-tools-adb

# Windows
# Android SDK'nın bir parçası (otomatik yüklenir)
```

**Telefonda USB Debugging Aç:**
1. Ayarlar > Hakkında Telefon
2. "Derleme numarası"na 7 kez dokunun
3. Geri dön: Ayarlar > Geliştirici Seçenekleri
4. USB Debugging > Etkinleştir

**Adımlar:**
```bash
# 1. Telefonu USB'ye bağla
# 2. Scripti çalıştır ve seçim yap: 4
# 3. Bekle (ilk kez 5-10 dakika)
```

---

### **5️⃣ Expo Go ile Telefona Gönder**

**Gereksinimler:**
- Expo Go uygulaması (telefonun App Store'undan indirme)
- Aynı WiFi ağı

**Adımlar:**
1. Telefonda Expo Go'yu indir ve aç
2. Scripti çalıştır: seçim 5
3. QR kodu telefon kamerasıyla tara
4. Otomatik yüklenir

---

## 🎯 Önerilen Yol

### Başlangıç için:
```bash
# Option 1 - En kolay (bulutta)
./build-android.sh
# Seçim: 1
```

### Daha sonra:
```bash
# Option 5 - Hızlı test
./build-android.sh
# Seçim: 5 (Expo Go)
```

---

## 📝 APK Dosyası Özellikleri

- **Ad:** Albino-AI-v1.0.0.apk
- **Boyut:** ~85MB
- **Min Android:** 8.0+
- **RAM:** 4GB+ (6GB önerilir)
- **Depolama:** 500MB+

---

## 🔄 APK Güncellemesi

### Kodları değiştirdiysen:

```bash
# 1. Git'e commit et
git add .
git commit -m "Güncelleme"

# 2. Sürümü güncelle (app.json)
# "version": "1.0.1"

# 3. APK'yı yeniden oluştur
./build-android.sh
# Seçim: 1 veya 2
```

---

## ⚠️ Sorun Giderme

### "ANDROID_HOME bulunamadı"
```bash
# Ortam değişkenini kontrol et
echo $ANDROID_HOME  # Mac/Linux
echo %ANDROID_HOME%  # Windows

# Değiştirilmemişse ayarla
export ANDROID_HOME=/path/to/android/sdk
```

### "adb: command not found"
```bash
# Android SDK platform-tools'u yükle
# Android Studio > SDK Manager > Platform Tools

# Veya manuel:
echo $ANDROID_HOME/platform-tools >> $PATH
```

### "Emulator not found"
```bash
# Android Studio'da emülatör oluştur
# Tools > Device Manager > Create Device

# Veya komutla
emulator -list-avds  # Listele
emulator -avd pixel_4  # Başlat
```

### "USB Debugging'i aç" hatası
1. Ayarlar > Geliştirici Seçenekleri > USB Debugging
2. "Bilgisayarı onayla" sor uyarı
3. "Always allow from this computer" seç
4. Yeniden dene

### "Node.js bulunamadı"
```bash
# İndir ve yükle
https://nodejs.org/  # LTS versiyonu

# Veya homebrew (Mac)
brew install node

# Veya apt (Linux)
sudo apt-get install nodejs npm
```

---

## 📱 Telefona Kurulum

APK oluşturduktan sonra:

1. **APK dosyasını telefona transfer et**
   ```bash
   # USB ile
   adb push ./Albino-AI.apk /sdcard/Download/
   
   # Veya dosya yöneticisinde
   # Bilgisayar > sdcard > Download
   ```

2. **Telefonda yükle**
   - Ayarlar > Güvenlik > Bilinmeyen Kaynaklar (Etkinleştir)
   - Dosya Yöneticisi > Download
   - Albino-AI.apk > Aç
   - Kur > Aç

3. **Sunucuyu yapılandır**
   - Uygulamayı aç
   - Ayarlar > Sunucu Adresi
   - http://192.168.1.100:5000 (kendi IP'ni yazın)
   - Bağlantıyı Test Et

---

## 🎉 Hazır!

Her seçim yapıldıktan sonra adımları izle ve APK'yı indir!

**Sorular varsa:** destek@albinoai.com
