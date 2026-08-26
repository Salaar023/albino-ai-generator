from flask import Blueprint, jsonify, send_file, current_app
import os
from datetime import datetime
from loguru import logger

download_bp = Blueprint('download', __name__)

# APK indirme linki (GitHub Releases)
APK_DOWNLOAD_URL = "https://github.com/Salaar023/albino-ai-generator/releases/download/v1.0.0/Albino-AI-v1.0.0.apk"
APK_SIZE = "85MB"
APK_VERSION = "1.0.0"

@download_bp.route('/apk/info', methods=['GET'])
def get_apk_info():
    """APK bilgilerini döndür."""
    return jsonify({
        'status': 'success',
        'apk': {
            'name': 'Albino AI',
            'version': APK_VERSION,
            'size': APK_SIZE,
            'download_url': APK_DOWNLOAD_URL,
            'release_date': '2026-08-26',
            'min_android_version': '8.0',
            'features': [
                '🖼️ Resim Oluşturma (Text-to-Image)',
                '🎬 Video Oluşturma (Text-to-Video)',
                '🤖 AI Asistanı',
                '📷 Kamera & Galeri Entegrasyonu',
                '💬 Gerçek Zamanlı Sohbet',
                '⚙️ Ayarlar & Konfigürasyon'
            ],
            'requirements': {
                'android_version': '8.0+',
                'ram': '4GB+',
                'storage': '500MB+',
                'internet': 'WiFi veya 4G'
            }
        },
        'timestamp': datetime.now().isoformat()
    }), 200

@download_bp.route('/apk/download-link', methods=['GET'])
def get_download_link():
    """APK indirme linkini döndür."""
    return jsonify({
        'status': 'success',
        'download_link': APK_DOWNLOAD_URL,
        'version': APK_VERSION,
        'size': APK_SIZE,
        'message': 'APK dosyası GitHub Releases sayfasından indirilecektir'
    }), 200

@download_bp.route('/apk/check-updates', methods=['GET'])
def check_updates():
    """Yeni sürüm kontrolü yap."""
    return jsonify({
        'status': 'success',
        'current_version': APK_VERSION,
        'latest_version': APK_VERSION,
        'update_available': False,
        'message': 'En yeni sürümü kullanıyorsunuz'
    }), 200

@download_bp.route('/apk/changelog', methods=['GET'])
def get_changelog():
    """Sürüm değişikliklerini döndür."""
    return jsonify({
        'status': 'success',
        'changelog': [
            {
                'version': '1.0.0',
                'release_date': '2026-08-26',
                'changes': [
                    '✨ İlk sürüm yayınlandı',
                    '🖼️ Resim oluşturma özelliği eklendi',
                    '🎬 Video oluşturma özelliği eklendi',
                    '🤖 AI asistanı entegre edildi',
                    '📱 Mobil uygulama optimize edildi',
                    '🎨 Modern arayüz tasarımı',
                    '🌙 Koyu mod desteği',
                    '🔧 Performans iyileştirmeleri'
                ]
            }
        ]
    }), 200

@download_bp.route('/apk/install-guide', methods=['GET'])
def get_install_guide():
    """Kurulum rehberi döndür."""
    return jsonify({
        'status': 'success',
        'guide': {
            'title': 'Albino AI - Kurulum Rehberi',
            'steps': [
                {
                    'step': 1,
                    'title': 'APK İndir',
                    'description': 'Aşağıdaki butona tıklayarak APK dosyasını indir',
                    'icon': '📥'
                },
                {
                    'step': 2,
                    'title': 'Bilinmeyen Kaynakları Etkinleştir',
                    'description': 'Ayarlar > Güvenlik > Bilinmeyen Kaynaklar > Etkinleştir',
                    'icon': '🔓'
                },
                {
                    'step': 3,
                    'title': 'APK Dosyasını Aç',
                    'description': 'İndirilen APK dosyasına dokunarak yükle',
                    'icon': '📲'
                },
                {
                    'step': 4,
                    'title': 'Yüklemeyi Onayla',
                    'description': '"Kur" butonuna basarak yüklemeyi başlat',
                    'icon': '✅'
                },
                {
                    'step': 5,
                    'title': 'Uygulamayı Aç',
                    'description': 'Yükleme tamamlandıktan sonra "Aç" butonuna bas',
                    'icon': '🚀'
                },
                {
                    'step': 6,
                    'title': 'Sunucu Ayarla',
                    'description': 'Ayarlar > Sunucu Adresi > http://bilgisayar-ip:5000',
                    'icon': '⚙️'
                }
            ],
            'troubleshooting': [
                {
                    'problem': 'APK yüklenmedi',
                    'solution': 'Bilinmeyen kaynakları etkinleştir ve yeterli depolama alanın olduğundan emin ol'
                },
                {
                    'problem': 'Sunucuya bağlanamıyor',
                    'solution': 'Telefon ve bilgisayarın aynı WiFi ağında olduğundan emin ol'
                },
                {
                    'problem': 'Resim/Video oluşturulmadı',
                    'solution': 'Sunucunun çalıştığından emin ol ve günlükleri kontrol et'
                }
            ]
        }
    }), 200
