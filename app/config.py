import os
from dotenv import load_dotenv

load_dotenv()

class Config:
    """Base configuration."""
    
    # Flask
    SECRET_KEY = os.getenv('SECRET_KEY', 'dev-secret-key')
    DEBUG = os.getenv('DEBUG', False)
    
    # GPU
    USE_GPU = os.getenv('USE_GPU', 'true').lower() == 'true'
    DEVICE = os.getenv('DEVICE', 'cuda:0' if USE_GPU else 'cpu')
    
    # Models
    IMAGE_MODEL = os.getenv('IMAGE_MODEL', 'stable-diffusion-v1-5')
    VIDEO_MODEL = os.getenv('VIDEO_MODEL', 'modelscope-text2video')
    CHAT_MODEL = os.getenv('CHAT_MODEL', 'gpt-3.5-turbo')
    
    # Paths
    MODEL_CACHE_DIR = os.getenv('MODEL_CACHE_DIR', './models')
    OUTPUT_DIR = os.getenv('OUTPUT_DIR', './outputs')
    UPLOAD_DIR = os.path.join(os.getcwd(), 'static', 'uploads')
    
    # API Keys
    OPENAI_API_KEY = os.getenv('OPENAI_API_KEY')
    HUGGINGFACE_API_KEY = os.getenv('HUGGINGFACE_API_KEY')
    
    # Database
    DATABASE_URL = os.getenv('DATABASE_URL', 'sqlite:///albino.db')
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    
    # Redis
    REDIS_URL = os.getenv('REDIS_URL', 'redis://localhost:6379/0')
    
    # File uploads
    MAX_FILE_SIZE = os.getenv('MAX_FILE_SIZE', '500MB')
    ALLOWED_EXTENSIONS = set(os.getenv('ALLOWED_EXTENSIONS', 'png,jpg,jpeg,mp4,avi,mov').split(','))
    
    # Server
    HOST = os.getenv('HOST', '0.0.0.0')
    PORT = int(os.getenv('PORT', 5000))
    WORKERS = int(os.getenv('WORKERS', 4))
