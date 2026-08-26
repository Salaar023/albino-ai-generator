@echo off
REM Albino AI - Release Script (Windows)
REM GitHub Releases'e otomatik olarak APK yükler

echo.
echo ====================================================
echo   Release Albino AI - GitHub Release Olustur
echo ====================================================
echo.

REM GitHub CLI kontrol
where gh >nul 2>&1
if errorlevel 1 (
    echo X GitHub CLI yuklu degil!
    echo Indir: https://cli.github.com/
    pause
    exit /b 1
)

echo OK GitHub CLI bulundu

REM GitHub oturumu kontrol
gh auth status >nul 2>&1
if errorlevel 1 (
    echo ^ GitHub'da oturum aciniz gerekli
    call gh auth login
)

echo.

REM Surumu sor
set /p version="Surum numarasi girin (orn: 1.0.0): "

if "%version%"==" (
    echo X Surum numarasi bos olamaz
    pause
    exit /b 1
)

echo.
echo ^ Release Detaylari:
echo   Surum: v%version%
echo   Proje: albino-ai-generator
echo   APK: Albino-AI-v%version%.apk
echo.

set /p confirm="Devam etmek istiyor musun? (y/n): "

if not "%confirm%"=="y" (
    echo X Iptal edildi
    exit /b 1
)

echo.

REM APK dosyasini kontrol et
if not exist "mobile\Albino-AI-v%version%.apk" (
    echo ^ APK dosyasi bulunamadi: mobile/Albino-AI-v%version%.apk
    echo.
    set /p apk_path="APK dosyasinin yolu: "
    
    if not exist "%apk_path%" (
        echo X Dosya bulunamadi: %apk_path%
        pause
        exit /b 1
    )
) else (
    set apk_path=mobile\Albino-AI-v%version%.apk
)

echo OK APK dosyasi bulundu
echo   Dosya: %apk_path%
echo.

echo ^ Release Notlari:
echo.
echo   1 - Otomatik (sablon)
echo   2 - Manuel (kendi yaz)
echo.

set /p notes_choice="Secim yap (1-2): "

if "%notes_choice%"=="1" (
    set notes=Release Albino AI v%version% - APK ready to download
) else if "%notes_choice%"=="2" (
        echo Release notlarini yazin (Ctrl+Z ile bitir):
        for /f "delims=" %%%%a in ('more') do (
            set notes=!notes!%%%%a
        )
    ) else (
        set notes=Albino AI v%version% - Release
    )

echo.
echo ^ Release olusturuluyor...
echo.

REM Release olustur
call gh release create "v%version%" --title "Release Albino AI v%version%" --notes "%notes%" "%apk_path%"

if errorlevel 1 (
    echo X Release olusturulurken hata olusdu
    pause
    exit /b 1
)

echo.
echo OK Release basariyla olusturuldu!
echo.
echo ^ Indirme Linki:
echo https://github.com/Salaar023/albino-ai-generator/releases/download/v%version%/Albino-AI-v%version%.apk
echo.
echo ^ Release Sayfasi:
echo https://github.com/Salaar023/albino-ai-generator/releases/tag/v%version%
echo.

pause
