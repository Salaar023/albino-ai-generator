# Albino AI - Video & Resim Oluşturma Yapay Zeka Sistemi

**Albino AI**, video oluşturma, resim oluşturma ve entegre bir yapay zeka asistanını birleştiren açık kaynaklı bir yapay zeka sistemidir.

## Özellikler

✨ **Resim Oluşturma**
- Metinden resim oluşturma (Text-to-Image) using Stable Diffusion
- Resimden resim dönüştürme (Image-to-Image)
- Stil transfer yetenekleri
- Toplu işlem desteği

🎬 **Video Oluşturma**
- Metinden video oluşturma (Text-to-Video)
- Video iyileştirme ve büyütme
- Kare enterpolasyonu
- Özel video düzenleme yapay zeka ile

🤖 **Yapay Zeka Asistanı**
- Doğal dil işleme
- Bağlama duyarlı yanıtlar
- Resim/video oluşturma entegrasyonu
- Gerçek zamanlı sohbet arayüzü

## Proje Yapısı

```
albino-ai-generator/
├── app/
│   ├── __init__.py
│   ├── main.py
│   ├── config.py
│   └── routes/
│       ├── __init__.py
│       ├── image_routes.py
│       ├── video_routes.py
│       └── chat_routes.py
├── models/
│   ├── __init__.py
│   ├── image_generator.py
│   ├── video_generator.py
│   └── ai_assistant.py
├── utils/
│   ├── __init__.py
│   ├── file_handler.py
│   ├── validators.py
│   └── logger.py
├── static/
│   └── uploads/
├── templates/
│   └── index.html
├── tests/
├── docker/
│   ├── Dockerfile
│   └── docker-compose.yml
├── requirements.txt
└── README.md
```

## Kurulum

### Ön Gereksinimler
- Python 3.9+
- CUDA 11.8+ (GPU hızlandırması için)
- FFmpeg

### Adım Adım Kurulum

```bash
# Repository'yi klonla
git clone https://github.com/Salaar023/albino-ai-generator.git
cd albino-ai-generator

# Sanal ortam oluştur
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate

# Bağımlılıkları yükle
pip install -r requirements.txt

# Modelleri indir
python scripts/download_models.py
```

## Kullanım

### Sunucuyu Başlat

```bash
python app/main.py
```

Web arayüzüne erişim: `http://localhost:5000`

### Resim Oluşturma

```python
from models.image_generator import ImageGenerator

gen = ImageGenerator()
image = gen.generate("dağlar üzerinde güzel bir gün batımı")
image.save("output.png")
```

### Video Oluşturma

```python
from models.video_generator import VideoGenerator

gen = VideoGenerator()
video = gen.generate("bir kedi çimen içinde koşuyor")
video.save("output.mp4")
```

### Yapay Zeka Asistanı

```python
from models.ai_assistant import AlbinoAssistant

assistant = AlbinoAssistant()
response = assistant.chat("Bana bir ejderha resmi oluştur")
```

## API Uç Noktaları

### Resim Oluşturma
- `POST /api/image/generate` - Metinden resim oluştur
- `POST /api/image/transform` - Mevcut resmi dönüştür
- `GET /api/image/<id>` - Oluşturulan resmi al

### Video Oluşturma
- `POST /api/video/generate` - Metinden video oluştur
- `POST /api/video/enhance` - Video kalitesini iyileştir
- `GET /api/video/<id>` - Oluşturulan videoyu al

### Yapay Zeka Asistanı
- `POST /api/chat/message` - Asistana mesaj gönder
- `GET /api/chat/history` - Sohbet geçmişini al
- `POST /api/chat/generate-with-ai` - Yapay zeka talimatları ile içerik oluştur

## Yapılandırma

`.env` dosyası oluştur:

```env
FLASK_ENV=development
DEBUG=True
SECRET_KEY=gizli-anahtar-buraya

# GPU Ayarları
USE_GPU=true
DEVICE=cuda:0

# Model Ayarları
IMAGE_MODEL=stable-diffusion-v1-5
VIDEO_MODEL=modelscope-text2video

# API Anahtarları
OPENAI_API_KEY=anahtar-buraya
HUGGINGFACE_API_KEY=anahtar-buraya
```

## Docker ile Kurulum

```bash
docker-compose -f docker/docker-compose.yml up -d
```

## Performans

### Önerilen Donanım
- **GPU**: NVIDIA RTX 3090 veya daha iyi
- **RAM**: Minimum 32GB
- **Depolama**: Modeller ve çıktılar için 100GB

### Optimizasyon İpuçları
- GPU hızlandırması (CUDA) kullan
- Model kuantizasyonunu etkinleştir
- Çoklu istekler için toplu işlem kullan
- Oluşturulan içeriği önbelleğe al

## Katkıda Bulunma

Katkılarınız hoş geldiniz! Lütfen:

1. Repository'yi fork et
2. Feature branch oluştur (`git checkout -b feature/harika-ozellik`)
3. Değişiklikleri commit et (`git commit -m 'Harika özellik ekle'`)
4. Branch'e push et (`git push origin feature/harika-ozellik`)
5. Pull Request aç

## Lisans

MIT Lisansı - Detaylar için LICENSE dosyasını görün

## Destek

- 📧 Email: destek@albinoai.com
- 💬 Discord: [Topluluğumuza Katıl](https://discord.gg/albinoai)
- 📚 Dokümantasyon: [Tam Dokümantasyon](https://docs.albinoai.com)

## Teşekkürler

- Hugging Face - Transformers ve Diffusers için
- Stability AI - Stable Diffusion için
- OpenAI - GPT modelleri için
- PyTorch ekibi

---

**Albino AI Ekibi tarafından ❤️ ile yapılmıştır**
