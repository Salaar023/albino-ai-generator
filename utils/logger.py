from loguru import logger
import sys
import os

def setup_logger():
    """Configure logging for the application."""
    
    # Remove default handler
    logger.remove()
    
    # Add console handler
    logger.add(
        sys.stdout,
        colorize=True,
        format="<level>{level: <8}</level> | <cyan>{name}</cyan>:<cyan>{function}</cyan>:<cyan>{line}</cyan> - <level>{message}</level>"
    )
    
    # Add file handler
    log_dir = "logs"
    os.makedirs(log_dir, exist_ok=True)
    
    logger.add(
        os.path.join(log_dir, "albino_{time}.log"),
        rotation="500 MB",
        retention="10 days",
        format="{time} | {level: <8} | {name}:{function}:{line} - {message}"
    )
    
    return logger
