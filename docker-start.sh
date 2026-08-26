#!/bin/bash

# Albino AI - Docker ile Başlatma Scripti

echo "🐳 Albino AI Docker ile Başlatılıyor..."
echo ""

# Renk kodları
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Docker kontrol
if ! command -v docker &> /dev/null; then
    echo "❌ Docker yüklü değil!"
    echo "Docker yükleyin: https://www.docker.com/products/docker-desktop"
    exit 1
fi

echo -e "${GREEN}✅ Docker bulundu${NC}"

# Docker Compose kontrol
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose yüklü değil!"
    echo "Docker Compose yükleyin: https://docs.docker.com/compose/install/"
    exit 1
fi

echo -e "${GREEN}✅ Docker Compose bulundu${NC}"
echo ""

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}🐳 Docker ile Albino AI Başlatılıyor${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

echo -e "${YELLOW}⚠️  .env dosyasını kontrol et:${NC}"
if [ ! -f ".env" ]; then
    echo "ℹ️  .env dosyası bulunamadı. .env.example'dan kopyalanıyor..."
    cp .env.example .env
fi

echo ""
echo -e "${YELLOW}📝 Seçenekler:${NC}"
echo -e "${GREEN}1${NC}) Hizmeti Başlat (Arka Planda)"
echo -e "${GREEN}2${NC}) Hizmeti Başlat (Ön Planda - Log Göster)"
echo -e "${GREEN}3${NC}) Hizmetleri Durdur"
echo -e "${GREEN}4${NC}) Hizmetleri Tamamen Sil"
echo -e "${GREEN}5${NC}) Logları Göster"
echo ""

read -p "Seçim yapın (1-5): " choice

case $choice in
    1)
        echo -e "${BLUE}🚀 Hizmeti başlatılıyor...${NC}"
        docker-compose -f docker/docker-compose.yml up -d
        echo -e "${GREEN}✅ Hizmeti başlatıldı!${NC}"
        echo -e "${YELLOW}🌐 Web Arayüzü: http://localhost:5000${NC}"
        ;;
    2)
        echo -e "${BLUE}🚀 Hizmeti başlatılıyor (loglar gösteriliyor)...${NC}"
        docker-compose -f docker/docker-compose.yml up
        ;;
    3)
        echo -e "${YELLOW}⏹️  Hizmeti durdurulıyor...${NC}"
        docker-compose -f docker/docker-compose.yml down
        echo -e "${GREEN}✅ Hizmet durduruldu!${NC}"
        ;;
    4)
        echo -e "${YELLOW}🗑️  Hizmeler tamamen silinecek...${NC}"
        read -p "Emin misin? (y/n): " confirm
        if [ "$confirm" = "y" ]; then
            docker-compose -f docker/docker-compose.yml down -v
            echo -e "${GREEN}✅ Hizmeler silindi!${NC}"
        fi
        ;;
    5)
        echo -e "${BLUE}📋 Loglar gösteriliyor...${NC}"
        docker-compose -f docker/docker-compose.yml logs -f
        ;;
    *)
        echo -e "❌ Geçersiz seçim!"
        exit 1
        ;;
esac
