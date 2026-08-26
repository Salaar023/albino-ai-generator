import os
from flask import Flask, render_template, jsonify, request, send_file
from flask_cors import CORS
from app.config import Config
import requests
from datetime import datetime
import logging

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

def create_app(config_class=Config):
    """Application factory function."""
    app = Flask(__name__, template_folder='templates', static_folder='static')
    app.config.from_object(config_class)
    
    # Enable CORS
    CORS(app)
    
    # Register blueprints
    from app.routes.image_routes import image_bp
    from app.routes.video_routes import video_bp
    from app.routes.chat_routes import chat_bp
    from app.routes.download_routes import download_bp
    
    app.register_blueprint(image_bp, url_prefix='/api/image')
    app.register_blueprint(video_bp, url_prefix='/api/video')
    app.register_blueprint(chat_bp, url_prefix='/api/chat')
    app.register_blueprint(download_bp, url_prefix='/api/download')
    
    # Ana sayfa
    @app.route('/')
    def index():
        return render_template('index.html')
    
    # Durum kontrol
    @app.route('/api/health')
    def health():
        return jsonify({
            'status': 'success',
            'message': 'Albino AI çalışıyor!',
            'timestamp': datetime.now().isoformat(),
            'version': '1.0.0'
        }), 200
    
    return app
