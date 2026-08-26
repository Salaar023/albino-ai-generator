from flask import Flask
from flask_cors import CORS
from app.config import Config

def create_app(config_class=Config):
    """Application factory function."""
    app = Flask(__name__)
    app.config.from_object(config_class)
    
    # Enable CORS
    CORS(app)
    
    # Register blueprints
    from app.routes.image_routes import image_bp
    from app.routes.video_routes import video_bp
    from app.routes.chat_routes import chat_bp
    
    app.register_blueprint(image_bp, url_prefix='/api/image')
    app.register_blueprint(video_bp, url_prefix='/api/video')
    app.register_blueprint(chat_bp, url_prefix='/api/chat')
    
    return app
