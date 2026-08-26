# Albino AI - Video & Image Generation with AI Assistant

**Albino AI** is an open-source artificial intelligence system that combines video generation, image generation, and an intelligent AI assistant in one unified platform.

## Features

✨ **Image Generation**
- Text-to-image generation using Stable Diffusion
- Image-to-image transformation
- Style transfer capabilities
- Batch processing support

🎬 **Video Generation**
- Text-to-video creation
- Video enhancement and upscaling
- Frame interpolation
- Custom video editing with AI

🤖 **AI Assistant**
- Natural language processing
- Context-aware responses
- Integration with image/video generation
- Real-time chat interface

## Project Structure

```
albino-ai-generator/
├── app/
│   ├── __init__.py
│   ├── main.py
│   ├── config.py
│   └── routes/
│       ├── __init__.py
│       ├── image_routes.py
│       ├── video_routes.py
│       └── chat_routes.py
├── models/
│   ├── __init__.py
│   ├── image_generator.py
│   ├── video_generator.py
│   └── ai_assistant.py
├── utils/
│   ├── __init__.py
│   ├── file_handler.py
│   ├── validators.py
│   └── logger.py
├── static/
│   └── uploads/
├── templates/
│   └── index.html
├── tests/
├── docker/
│   ├── Dockerfile
│   └── docker-compose.yml
├── requirements.txt
└── README.md
```

## Installation

### Prerequisites
- Python 3.9+
- CUDA 11.8+ (for GPU acceleration)
- FFmpeg

### Setup

```bash
# Clone repository
git clone https://github.com/Salaar023/albino-ai-generator.git
cd albino-ai-generator

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Download models
python scripts/download_models.py
```

## Usage

### Start the Server

```bash
python app/main.py
```

Access the web interface at `http://localhost:5000`

### Image Generation

```python
from models.image_generator import ImageGenerator

gen = ImageGenerator()
image = gen.generate("a beautiful sunset over mountains")
image.save("output.png")
```

### Video Generation

```python
from models.video_generator import VideoGenerator

gen = VideoGenerator()
video = gen.generate("a cat running through a field")
video.save("output.mp4")
```

### AI Assistant

```python
from models.ai_assistant import AlbinoAssistant

assistant = AlbinoAssistant()
response = assistant.chat("Generate an image of a dragon")
```

## API Endpoints

### Image Generation
- `POST /api/image/generate` - Generate image from text
- `POST /api/image/transform` - Transform existing image
- `GET /api/image/<id>` - Retrieve generated image

### Video Generation
- `POST /api/video/generate` - Generate video from text
- `POST /api/video/enhance` - Enhance video quality
- `GET /api/video/<id>` - Retrieve generated video

### AI Assistant
- `POST /api/chat` - Send message to AI assistant
- `GET /api/chat/history` - Get chat history
- `POST /api/chat/generate-with-ai` - Generate content via AI instructions

## Configuration

Create `.env` file:

```env
FLASK_ENV=development
DEBUG=True
SECRET_KEY=your-secret-key

# GPU Settings
USE_GPU=true
DEVICE=cuda:0

# Model Settings
IMAGE_MODEL=stable-diffusion-v1-5
VIDEO_MODEL=modelscope-text2video

# API Keys (if using external APIs)
OPENAI_API_KEY=your-key
HUGGINGFACE_API_KEY=your-key
```

## Docker Setup

```bash
docker-compose -f docker/docker-compose.yml up -d
```

## Performance

### Recommended Hardware
- **GPU**: NVIDIA RTX 3090 or better
- **RAM**: 32GB minimum
- **Storage**: 100GB for models and outputs

### Optimization Tips
- Use GPU acceleration (CUDA)
- Enable model quantization
- Use batch processing for multiple requests
- Cache generated content

## Contributing

Contributions are welcome! Please:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

MIT License - see LICENSE file for details

## Support

- 📧 Email: support@albinoai.com
- 💬 Discord: [Join our community](https://discord.gg/albinoai)
- 📚 Documentation: [Full Docs](https://docs.albinoai.com)

## Acknowledgments

- Hugging Face for Transformers and Diffusers
- Stability AI for Stable Diffusion
- OpenAI for GPT models
- PyTorch team

---

**Made with ❤️ by Albino AI Team**
