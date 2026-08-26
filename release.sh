#!/bin/bash

# Albino AI - Release Script
# GitHub Releases'e otomatik olarak APK yükler

echo ""
echo "====================================================="
echo "  🚀 Albino AI - GitHub Release Oluştur"
echo "====================================================="
echo ""

# Renk kodları
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# GitHub CLI kontrol
if ! command -v gh &> /dev/null; then
    echo -e "${RED}✗ GitHub CLI yüklü değil!${NC}"
    echo "İndir: https://cli.github.com/"
    echo ""
    echo "Mac: brew install gh"
    echo "Linux: sudo apt-get install gh"
    echo "Windows: https://cli.github.com/"
    exit 1
fi

echo -e "${GREEN}✓ GitHub CLI bulundu${NC}"

# GitHub oturumu kontrol
if ! gh auth status &> /dev/null; then
    echo -e "${YELLOW}⚠ GitHub'da oturum açmanız gerekli${NC}"
    gh auth login
fi

echo ""

# Sürüm numarasını sor
read -p "Sürüm numarası girin (örn: 1.0.0): " version

if [ -z "$version" ]; then
    echo -e "${RED}✗ Sürüm numarası boş olamaz${NC}"
    exit 1
fi

echo ""
echo -e "${BLUE}📋 Release Detayları:${NC}"
echo "  Sürüm: v$version"
echo "  Proje: albino-ai-generator"
echo "  APK: Albino-AI-v$version.apk"
echo ""

read -p "Devam etmek istiyor musun? (y/n): " confirm

if [ "$confirm" != "y" ]; then
    echo -e "${RED}✗ İptal edildi${NC}"
    exit 1
fi

echo ""

# APK dosyasını kontrol et
if [ ! -f "mobile/Albino-AI-v$version.apk" ]; then
    echo -e "${YELLOW}⚠ APK dosyası bulunamadı: mobile/Albino-AI-v$version.apk${NC}"
    echo ""
    read -p "APK dosyasının yolu: " apk_path
    
    if [ ! -f "$apk_path" ]; then
        echo -e "${RED}✗ Dosya bulunamadı: $apk_path${NC}"
        exit 1
    fi
else
    apk_path="mobile/Albino-AI-v$version.apk"
fi

echo -e "${GREEN}✓ APK dosyası bulundu${NC}"
echo "  Dosya: $apk_path"
echo "  Boyut: $(ls -lh $apk_path | awk '{print $5}')"
echo ""

# Release açıklaması
echo -e "${BLUE}📝 Release Notları:${NC}"
echo ""
echo "1. Otomatik (şablon)"
echo "2. Manuel (kendi yaz)"
echo ""
read -p "Seçim yap (1-2): " notes_choice

if [ "$notes_choice" = "1" ]; then
    notes="🎉 Albino AI v$version

✨ Özellikler:
- 🖼️ Resim Oluşturma (Text-to-Image)
- 🎬 Video Oluşturma (Text-to-Video)
- 🤖 AI Asistanı
- 📷 Kamera & Galeri Entegrasyonu
- 💬 Gerçek Zamanlı Sohbet
- ⚙️ Ayarlar & Konfigürasyon
- 🌙 Koyu Mod Desteği

📋 Sistem Gereksinimleri:
- Android 8.0+
- RAM: 4GB+
- Depolama: 500MB+

📥 Kurulum:
1. APK dosyasını indir
2. Telefonun Ayarları > Bilinmeyen Kaynaklar
3. APK dosyasını aç
4. Kur butonuna bas
5. Uygulamayı başlat

📚 Belgeler:
- https://github.com/Salaar023/albino-ai-generator/blob/main/README_TR.md
- https://github.com/Salaar023/albino-ai-generator/blob/main/mobile/KURULUM_TALIMATLARI.md

🐛 Sorun Giderme:
Ayarlar > Bağlantıyı Test Et

💬 Destek: destek@albinoai.com"
elif [ "$notes_choice" = "2" ]; then
    echo "Release notlarını yazın (Ctrl+D ile bitir):"
    notes=$(cat)
else
    notes="Albino AI v$version - Release"
fi

echo ""
echo -e "${BLUE}🚀 Release oluşturuluyor...${NC}"
echo ""

# Release oluştur
gh release create "v$version" \
    --title "🎉 Albino AI v$version" \
    --notes "$notes" \
    "$apk_path"

if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}✓ Release başarıyla oluşturuldu!${NC}"
    echo ""
    echo -e "${YELLOW}📥 İndirme Linki:${NC}"
    echo "https://github.com/Salaar023/albino-ai-generator/releases/download/v$version/$(basename $apk_path)"
    echo ""
    echo -e "${YELLOW}🌐 Release Sayfası:${NC}"
    echo "https://github.com/Salaar023/albino-ai-generator/releases/tag/v$version"
    echo ""
else
    echo -e "${RED}✗ Release oluşturulurken hata oluştu${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Tamamlandı!${NC}"
echo ""
