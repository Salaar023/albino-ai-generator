@echo off
REM Albino AI - Başlatma Scripti (Windows)

echo.
echo ====================================================
echo   🚀 Albino AI Başlatılıyor...
echo ====================================================
echo.

REM Python kontrol
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python yüklü değil!
    echo Python yükleyin: https://www.python.org/downloads/
    pause
    exit /b 1
)

echo ✅ Python bulundu
echo.

REM Virtual Environment oluştur/aktifleştir
if not exist "venv" (
    echo 📦 Virtual environment oluşturuluyor...
    python -m venv venv
)

echo 🔌 Virtual environment aktivleştiriliyor...
call venv\Scripts\activate.bat

REM Bağımlılıkları yükle
echo 📥 Bağımlılıklar yükleniyor...
pip install -q -r requirements.txt

REM .env dosyası kontrol
if not exist ".env" (
    echo ⚠️ .env dosyası bulunamadı
    copy .env.example .env
    echo ✅ .env dosyası oluşturuldu
)

REM Çıktı klasörleri oluştur
if not exist "static\outputs" mkdir static\outputs
if not exist "logs" mkdir logs
if not exist "models" mkdir models

echo.
echo ====================================================
echo ✅ Hazırlamalar tamamlandı!
echo ====================================================
echo.
echo 🌐 Web Arayüzü: http://localhost:5000
echo 📱 Mobil Uygulama: Ayrı olarak başlatın
echo.
echo ====================================================
echo Albino AI Uygulaması Başlatılıyor...
echo ====================================================
echo.

REM Uygulamayı başlat
python app/main.py

pause
