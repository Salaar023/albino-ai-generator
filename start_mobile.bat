@echo off
REM Albino AI Mobile - Başlatma Scripti (Windows)

echo.
echo ====================================================
echo   📱 Albino AI Mobile Başlatılıyor...
echo ====================================================
echo.

REM Node.js kontrol
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js yüklü değil!
    echo Node.js yükleyin: https://nodejs.org/
    pause
    exit /b 1
)

echo ✅ Node.js bulundu: 
node --version
echo.

REM Mobile klasörüne git
cd mobile

REM node_modules kontrol
if not exist "node_modules" (
    echo 📦 Bağımlılıklar yükleniyor...
    call npm install
) else (
    echo ✅ Bağımlılıklar zaten yüklü
)

echo.
echo ====================================================
echo 📱 Albino AI Mobile Başlatılıyor
echo ====================================================
echo.
echo 📝 Seçenekler:
echo   1 - Web Tarayıcıda Çalıştır (Expo Web)
echo   2 - Android Emülatöründe Çalıştır
echo   3 - iOS Simülatöründe Çalıştır (Mac)
echo   4 - Geliştirme Sunucusu Başlat (QR Kod)
echo.

set /p choice="Seçim yapın (1-4): "

if "%choice%"=="1" (
    echo 🌐 Web Tarayıcıda açılıyor...
    call npm run web
) else if "%choice%"=="2" (
    echo 🤖 Android Emülatöründe açılıyor...
    call npm run android
) else if "%choice%"=="3" (
    echo 🍎 iOS Simülatöründe açılıyor...
    call npm run ios
) else if "%choice%"=="4" (
    echo 🔌 Geliştirme sunucusu başlatılıyor...
    call npm start
) else (
    echo ❌ Geçersiz seçim!
    pause
    exit /b 1
)

pause
