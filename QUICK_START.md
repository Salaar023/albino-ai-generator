# Albino AI - Hızlı Başlama Rehberi

## 🚀 Seçenek 1: Basit Python (Önerilen)

### Windows:
```batch
start.bat
```

### Mac/Linux:
```bash
chmod +x start.sh
./start.sh
```

**Sonra aç:** `http://localhost:5000`

---

## 📱 Seçenek 2: Mobil Uygulama

### Windows:
```batch
start_mobile.bat
```

### Mac/Linux:
```bash
chmod +x start_mobile.sh
./start_mobile.sh
```

**Seç:**
- **Web** - Tarayıcıda test et
- **Android** - Android emülatöründe çalıştır
- **iOS** - iOS simülatöründe çalıştır (Mac)
- **Expo** - Telefonda QR kod ile aç

---

## 🐳 Seçenek 3: Docker

### Windows/Mac/Linux:
```bash
chmod +x docker-start.sh
./docker-start.sh
```

**Seç:**
- **1** - Hizmeti başlat (arka planda)
- **2** - Hizmeti başlat (logları göster)
- **3** - Hizmeti durdur
- **4** - Hizmetleri sil
- **5** - Logları göster

---

## 📋 Manuel Kurulum

### Backend (Web API):

```bash
# 1. Python bağımlılıklarını yükle
pip install -r requirements.txt

# 2. .env dosyası oluştur
cp .env.example .env

# 3. Uygulamayı çalıştır
python app/main.py
```

### Mobil (Expo):

```bash
# 1. Mobil klasörüne git
cd mobile

# 2. Bağımlılıkları yükle
npm install

# 3. Web tarayıcıda çalıştır
npm run web

# Veya Android'de
npm run android

# Veya Expo ile (QR kod)
npm start
```

---

## 🔧 Yapılandırma

### Backend Sunucusu (.env):

```env
# Flask Ayarları
FLASK_ENV=development
DEBUG=True
SECRET_KEY=your-secret-key

# GPU Ayarları
USE_GPU=true
DEVICE=cuda:0

# Model Seçimi
IMAGE_MODEL=stable-diffusion-v1-5
VIDEO_MODEL=modelscope-text2video

# API Anahtarları
OPENAI_API_KEY=
HUGGINGFACE_API_KEY=
```

### Mobil IP Ayarı:

1. Bilgisayarın IP adresini bul:
   ```bash
   # Windows
   ipconfig
   
   # Mac/Linux
   ifconfig
   ```

2. Mobil Uygulamada (Ayarlar):
   - Sunucu Adresi: `http://192.168.1.100:5000`
   - "Bağlantıyı Test Et" butonuna bas

---

## 🌐 Erişim Adresleri

| Bileşen | URL | Not |
|---------|-----|-----|
| **Web Arayüzü** | `http://localhost:5000` | Tarayıcıda aç |
| **API** | `http://localhost:5000/api` | Programdan kullan |
| **Mobil (Web)** | `http://localhost:19006` | Expo web |
| **Mobil (Lokal)** | `http://192.168.x.x:5000` | Telefondan |

---

## ✅ İlk Test

### 1. Web Arayüzü Testi:
```bash
# Tarayıcıda açıncı
http://localhost:5000
```

### 2. API Testi (cURL):
```bash
# Resim oluştur
curl -X POST http://localhost:5000/api/image/generate \
  -H "Content-Type: application/json" \
  -d '{"prompt": "güzel bir gün batımı"}'

# Video oluştur
curl -X POST http://localhost:5000/api/video/generate \
  -H "Content-Type: application/json" \
  -d '{"prompt": "koşan bir kedi"}'

# Sohbet
curl -X POST http://localhost:5000/api/chat/message \
  -H "Content-Type: application/json" \
  -d '{"message": "Merhaba"}'
```

### 3. Python Testi:
```python
import requests

# Sunucu kontrolü
response = requests.get('http://localhost:5000')
print(f"Sunucu: {response.status_code}")

# Resim oluştur
response = requests.post(
    'http://localhost:5000/api/image/generate',
    json={'prompt': 'güzel bir gün batımı'}
)
print(response.json())
```

---

## 🚨 Sorun Giderme

### Port 5000 zaten kullanımda:
```bash
# Port numarasını değiştir
export PORT=5001
python app/main.py
```

### CUDA/GPU bulunamıyor:
```bash
# CPU'yu kullan
export USE_GPU=false
python app/main.py
```

### Bağımlılık hatası:
```bash
# Sanal ortamı sıfırla
rm -rf venv
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

### Docker hataları:
```bash
# Önceki konteynerları temizle
docker-compose -f docker/docker-compose.yml down -v
# Yeniden başlat
docker-compose -f docker/docker-compose.yml up
```

---

## 📚 Daha Fazla Bilgi

- [Backend Dokümantasyonu](README.md)
- [Türkçe Rehber](README_TR.md)
- [Mobil Kurulum](mobile/KURULUM_TALIMATLARI.md)
- [API Belgeleri](API.md) *(Yakında)*

---

## 💬 Destek

**Sorun yaşıyorsanız:**
1. GitHub Issues açın
2. Discord topluluğuna katılın
3. Email gönderin: destek@albinoai.com

---

**Başarılar! 🚀**
