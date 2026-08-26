#!/bin/bash

# Albino AI - Başlatma Scripti (Linux/Mac)

echo "🚀 Albino AI Başlatılıyor..."
echo ""

# Renk kodları
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Python kontrol
if ! command -v python3 &> /dev/null; then
    echo -e "${RED}❌ Python3 yüklü değil!${NC}"
    echo "Python3 yükleyin: https://www.python.org/downloads/"
    exit 1
fi

echo -e "${GREEN}✅ Python3 bulundu${NC}"

# Virtual Environment oluştur/aktifleştir
if [ ! -d "venv" ]; then
    echo -e "${BLUE}📦 Virtual environment oluşturuluyor...${NC}"
    python3 -m venv venv
fi

echo -e "${BLUE}🔌 Virtual environment aktivleştiriliyor...${NC}"
source venv/bin/activate

# Bağımlılıkları yükle
echo -e "${BLUE}📥 Bağımlılıklar yükleniyor...${NC}"
pip install -q -r requirements.txt

# .env dosyası kontrol
if [ ! -f ".env" ]; then
    echo -e "${YELLOW}⚠️ .env dosyası bulunamadı${NC}"
    cp .env.example .env
    echo -e "${GREEN}✅ .env dosyası oluşturuldu (.env.example'dan)${NC}"
fi

# Çıktı klasörleri oluştur
mkdir -p static/outputs
mkdir -p logs
mkdir -p models

echo ""
echo -e "${GREEN}✅ Hazırlamalar tamamlandı!${NC}"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}🎯 Albino AI Uygulaması Başlatılıyor${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "${YELLOW}🌐 Web Arayüzü: ${GREEN}http://localhost:5000${NC}"
echo -e "${YELLOW}📱 Mobil Uygulama: Ayrı olarak başlatın${NC}"
echo ""

# Uygulamayı başlat
python3 app/main.py
