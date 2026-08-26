from app import create_app
from app.config import Config
import logging
from loguru import logger

# Configure logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)

if __name__ == '__main__':
    app = create_app(Config)
    logger.info(f"Starting Albino AI on {Config.HOST}:{Config.PORT}")
    logger.info(f"Using device: {Config.DEVICE}")
    logger.info(f"Image model: {Config.IMAGE_MODEL}")
    logger.info(f"Video model: {Config.VIDEO_MODEL}")
    
    app.run(
        host=Config.HOST,
        port=Config.PORT,
        debug=Config.DEBUG
    )
