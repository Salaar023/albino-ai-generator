#!/bin/bash

# Albino AI Mobile - Başlatma Scripti (Linux/Mac)

echo "📱 Albino AI Mobile Başlatılıyor..."
echo ""

# Renk kodları
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Node.js kontrol
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js yüklü değil!${NC}"
    echo "Node.js yükleyin: https://nodejs.org/"
    exit 1
fi

echo -e "${GREEN}✅ Node.js bulundu: $(node --version)${NC}"

# Mobile klasörüne git
cd mobile

# node_modules kontrol
if [ ! -d "node_modules" ]; then
    echo -e "${BLUE}📦 Bağımlılıklar yükleniyor...${NC}"
    npm install
else
    echo -e "${GREEN}✅ Bağımlılıklar zaten yüklü${NC}"
fi

echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}📱 Albino AI Mobile Başlatılıyor${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "${YELLOW}📝 Seçenekler:${NC}"
echo -e "${GREEN}1${NC}) Web Tarayıcıda Çalıştır (Expo Web)"
echo -e "${GREEN}2${NC}) Android Emülatöründe Çalıştır"
echo -e "${GREEN}3${NC}) iOS Simülatöründe Çalıştır (Mac)"
echo -e "${GREEN}4${NC}) Geliştirme Sunucusu Başlat (QR Kod)"
echo ""

read -p "Seçim yapın (1-4): " choice

case $choice in
    1)
        echo -e "${BLUE}🌐 Web Tarayıcıda açılıyor...${NC}"
        npm run web
        ;;
    2)
        echo -e "${BLUE}🤖 Android Emülatöründe açılıyor...${NC}"
        npm run android
        ;;
    3)
        echo -e "${BLUE}🍎 iOS Simülatöründe açılıyor...${NC}"
        npm run ios
        ;;
    4)
        echo -e "${BLUE}🔌 Geliştirme sunucusu başlatılıyor...${NC}"
        npm start
        ;;
    *)
        echo -e "${RED}❌ Geçersiz seçim!${NC}"
        exit 1
        ;;
esac
