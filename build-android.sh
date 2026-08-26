#!/bin/bash

# Albino AI - Android APK Oluşturma Scripti

echo ""
echo "====================================================="
echo "  🤖 Albino AI - Android APK Oluşturma"
echo "====================================================="
echo ""

# Renk kodları
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Node.js kontrol
if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js yüklü değil!${NC}"
    echo "Node.js indir: https://nodejs.org/"
    exit 1
fi

echo -e "${GREEN}✅ Node.js bulundu: $(node --version)${NC}"

# npm kontrol
if ! command -v npm &> /dev/null; then
    echo -e "${RED}❌ npm yüklü değil!${NC}"
    exit 1
fi

echo -e "${GREEN}✅ npm bulundu: $(npm --version)${NC}"
echo ""

# Mobile klasörüne git
cd mobile

echo -e "${BLUE}📦 Bağımlılıklar kontrol ediliyor...${NC}"
if [ ! -d "node_modules" ]; then
    echo -e "${BLUE}📥 node_modules yükleniyor...${NC}"
    npm install
else
    echo -e "${GREEN}✅ node_modules zaten yüklü${NC}"
fi

echo ""
echo -e "${BLUE}🔑 EAS CLI kontrol ediliyor...${NC}"
if ! command -v eas &> /dev/null; then
    echo -e "${BLUE}📥 EAS CLI yükleniyor...${NC}"
    npm install -g eas-cli
fi

echo -e "${GREEN}✅ EAS CLI hazır${NC}"
echo ""

echo -e "${YELLOW}⚙️  Yapılandırma Seçenekleri:${NC}"
echo ""
echo -e "${GREEN}1${NC}) Bulutta APK Oluştur (EAS Cloud)"
echo -e "${GREEN}2${NC}) Lokal Oluştur (Bilgisayarında)"
echo -e "${GREEN}3${NC}) Android Emülatörde Çalıştır"
echo -e "${GREEN}4${NC}) Android Cihazda Çalıştır (adb)"
echo -e "${GREEN}5${NC}) Expo ile Cihaza Gönder (QR Kod)"
echo ""

read -p "Seçim yap (1-5): " choice

case $choice in
    1)
        echo ""
        echo -e "${BLUE}☁️  Bulutta APK Oluşturuluyor...${NC}"
        echo -e "${YELLOW}⏱️  Bu işlem 10-20 dakika sürebilir${NC}"
        echo ""
        
        # Expo hesabına giriş kontrol
        if ! eas whoami &> /dev/null; then
            echo -e "${YELLOW}🔑 Expo hesabına giriş gerekli${NC}"
            echo "https://expo.dev'de hesap oluştur (ücretsiz)"
            echo ""
            eas login
        fi
        
        echo -e "${BLUE}🔨 EAS Build başlatılıyor...${NC}"
        eas build --platform android --profile preview
        
        echo ""
        echo -e "${GREEN}✅ APK Oluşturuldu!${NC}"
        echo -e "${YELLOW}📥 Indirme linki yukarıda gösterildi${NC}"
        ;;
    2)
        echo ""
        echo -e "${BLUE}💻 Lokal APK Oluşturuluyor...${NC}"
        echo -e "${YELLOW}⚠️  Android SDK ve Java JDK gerekli${NC}"
        echo ""
        
        # Android SDK kontrol
        if [ -z "$ANDROID_HOME" ]; then
            echo -e "${YELLOW}⚠️  ANDROID_HOME ayarı bulunamadı${NC}"
            echo "Android Studio'yu yükle: https://developer.android.com/studio"
            exit 1
        fi
        
        echo -e "${GREEN}✅ Android SDK bulundu${NC}"
        echo ""
        
        eas build --platform android --profile preview --local --output ./Albino-AI.apk
        
        echo ""
        echo -e "${GREEN}✅ APK Oluşturuldu!${NC}"
        echo -e "${YELLOW}📁 Dosya: ./Albino-AI.apk${NC}"
        ;;
    3)
        echo ""
        echo -e "${BLUE}🤖 Android Emülatörde Çalıştırılıyor...${NC}"
        
        # Emülatör kontrol
        if ! command -v emulator &> /dev/null; then
            echo -e "${RED}❌ Android Emülatörü bulunamadı${NC}"
            echo "Android Studio'yu yükle ve emülatör oluştur"
            exit 1
        fi
        
        echo -e "${YELLOW}💡 Emülatörün açık olduğundan emin ol${NC}"
        echo ""
        
        npm run android
        ;;
    4)
        echo ""
        echo -e "${BLUE}📱 Fiziksel Android Cihazda Çalıştırılıyor...${NC}"
        echo -e "${YELLOW}⚠️  USB Debugging'i Aç:${NC}"
        echo "1. Ayarlar > Geliştirici Seçenekleri > USB Debugging"
        echo "2. Cihazı USB ile bilgisayara bağla"
        echo ""
        
        read -p "Cihaz bağlandı mı? (y/n): " confirm
        if [ "$confirm" = "y" ]; then
            echo -e "${BLUE}🔍 Cihazlar taranıyor...${NC}"
            adb devices
            echo ""
            npm run android
        else
            echo -e "${RED}❌ İşlem iptal edildi${NC}"
            exit 1
        fi
        ;;
    5)
        echo ""
        echo -e "${BLUE}📱 Expo ile Cihaza Gönderiliyor...${NC}"
        echo -e "${YELLOW}💡 Telefonunda Expo Go uygulamasını aç${NC}"
        echo ""
        
        npm start
        ;;
    *)
        echo -e "${RED}❌ Geçersiz seçim!${NC}"
        exit 1
        ;;
esac

echo ""
echo -e "${GREEN}✅ Tamamlandı!${NC}"
echo ""
