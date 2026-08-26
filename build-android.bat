@echo off
REM Albino AI - Android APK Oluşturma Scripti (Windows)

echo.
echo ====================================================
echo   ^> Albino AI - Android APK Oluşturma
echo ====================================================
echo.

REM Node.js kontrol
node --version >nul 2>&1
if errorlevel 1 (
    echo X Node.js yüklü değil!
    echo Node.js indir: https://nodejs.org/
    pause
    exit /b 1
)

echo OK Node.js bulundu: 
node --version

REM npm kontrol
npm --version >nul 2>&1
if errorlevel 1 (
    echo X npm yüklü değil!
    pause
    exit /b 1
)

echo OK npm bulundu: 
npm --version
echo.

REM Mobile klasörüne git
cd mobile

echo. & echo ^ Bağımlılıklar kontrol ediliyor...
if not exist "node_modules" (
    echo ^ node_modules yükleniyor...
    call npm install
) else (
    echo OK node_modules zaten yüklü
)

echo. & echo ^ EAS CLI kontrol ediliyor...
where eas >nul 2>&1
if errorlevel 1 (
    echo ^ EAS CLI yükleniyor...
    call npm install -g eas-cli
)

echo OK EAS CLI hazır
echo.

echo ^ Yapılandırma Seçenekleri:
echo.
echo   1 - Bulutta APK Oluştur (EAS Cloud)
echo   2 - Lokal Oluştur (Bilgisayarında)
echo   3 - Android Emülatörde Çalıştır
echo   4 - Android Cihazda Çalıştır (adb)
echo   5 - Expo ile Cihaza Gönder (QR Kod)
echo.

set /p choice="Seçim yap (1-5): "

if "%choice%"=="1" (
    echo.
    echo ^ Bulutta APK Oluşturuluyor...
    echo ^ Bu işlem 10-20 dakika sürebilir
    echo.
    
    call eas whoami >nul 2>&1
    if errorlevel 1 (
        echo ^ Expo hesabına giriş gerekli
        echo https://expo.dev'de hesap oluştur (ücretsiz)
        echo.
        call eas login
    )
    
    echo ^ EAS Build başlatılıyor...
    call eas build --platform android --profile preview
    
    echo.
    echo OK APK Oluşturuldu!
    echo ^ İndirme linki yukarıda gösterildi
) else if "%choice%"=="2" (
    echo.
    echo ^ Lokal APK Oluşturuluyor...
    echo ^ Android SDK ve Java JDK gerekli
    echo.
    
    if "%ANDROID_HOME%"==" (
        echo ^ ANDROID_HOME ayarı bulunamadı
        echo Android Studio'yu yükle: https://developer.android.com/studio
        pause
        exit /b 1
    )
    
    echo OK Android SDK bulundu
    echo.
    
    call eas build --platform android --profile preview --local --output ./Albino-AI.apk
    
    echo.
    echo OK APK Oluşturuldu!
    echo ^ Dosya: ./Albino-AI.apk
) else if "%choice%"=="3" (
    echo.
    echo ^ Android Emülatörde Çalıştırılıyor...
    echo ^ Emülatörün açık olduğundan emin ol
    echo.
    call npm run android
) else if "%choice%"=="4" (
    echo.
    echo ^ Fiziksel Android Cihazda Çalıştırılıyor...
    echo ^ USB Debugging'i Aç:
    echo   1. Ayarlar ^> Geliştiriciler Seçenekleri ^> USB Debugging
    echo   2. Cihazı USB ile bilgisayara bağla
    echo.
    
    set /p confirm="Cihaz bağlandı mı? (y/n): "
    if "%confirm%"=="y" (
        echo ^ Cihazlar taranıyor...
        call adb devices
        echo.
        call npm run android
    ) else (
        echo X İşlem iptal edildi
        exit /b 1
    )
) else if "%choice%"=="5" (
    echo.
    echo ^ Expo ile Cihaza Gönderiliyor...
    echo ^ Telefonunda Expo Go uygulamasını aç
    echo.
    call npm start
) else (
    echo X Geçersiz seçim!
    pause
    exit /b 1
)

echo.
echo OK Tamamlandı!
echo.

pause
