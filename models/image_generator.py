import torch
from diffusers import StableDiffusionPipeline, StableDiffusionImg2ImgPipeline
from PIL import Image
import os
from datetime import datetime
import uuid
from loguru import logger

class ImageGenerator:
    """Text-to-Image and Image-to-Image generation."""
    
    def __init__(self, model_id="runwayml/stable-diffusion-v1-5"):
        """Initialize image generator."""
        self.model_id = model_id
        self.device = "cuda" if torch.cuda.is_available() else "cpu"
        self.dtype = torch.float16 if self.device == "cuda" else torch.float32
        
        logger.info(f"Loading image model: {model_id}")
        logger.info(f"Using device: {self.device}")
        
        # Load text-to-image pipeline
        self.pipe_txt2img = StableDiffusionPipeline.from_pretrained(
            model_id,
            torch_dtype=self.dtype
        ).to(self.device)
        
        # Load image-to-image pipeline
        self.pipe_img2img = StableDiffusionImg2ImgPipeline.from_pretrained(
            model_id,
            torch_dtype=self.dtype
        ).to(self.device)
        
        # Enable optimization
        self.pipe_txt2img.enable_attention_slicing()
        self.pipe_img2img.enable_attention_slicing()
        
        logger.info("Image model loaded successfully")
    
    def generate(self, prompt, num_inference_steps=50, guidance_scale=7.5, height=512, width=512):
        """Generate image from text prompt."""
        try:
            logger.info(f"Generating image: {prompt}")
            
            with torch.no_grad():
                image = self.pipe_txt2img(
                    prompt=prompt,
                    height=height,
                    width=width,
                    num_inference_steps=num_inference_steps,
                    guidance_scale=guidance_scale
                ).images[0]
            
            # Save image
            output_dir = "static/outputs"
            os.makedirs(output_dir, exist_ok=True)
            
            image_id = str(uuid.uuid4())
            image_path = os.path.join(output_dir, f"{image_id}.png")
            image.save(image_path)
            
            logger.info(f"Image saved: {image_path}")
            return image_path
        
        except Exception as e:
            logger.error(f"Error generating image: {str(e)}")
            raise
    
    def transform(self, image, prompt, strength=0.75, guidance_scale=7.5, num_inference_steps=50):
        """Transform existing image with text guidance."""
        try:
            logger.info(f"Transforming image with prompt: {prompt}")
            
            # Load input image
            if isinstance(image, str):
                pil_image = Image.open(image)
            else:
                pil_image = Image.open(image.stream)
            
            # Resize to standard size
            pil_image = pil_image.resize((512, 512))
            
            with torch.no_grad():
                transformed = self.pipe_img2img(
                    prompt=prompt,
                    image=pil_image,
                    strength=strength,
                    guidance_scale=guidance_scale,
                    num_inference_steps=num_inference_steps
                ).images[0]
            
            # Save result
            output_dir = "static/outputs"
            os.makedirs(output_dir, exist_ok=True)
            
            image_id = str(uuid.uuid4())
            output_path = os.path.join(output_dir, f"{image_id}.png")
            transformed.save(output_path)
            
            logger.info(f"Image transformed and saved: {output_path}")
            return output_path
        
        except Exception as e:
            logger.error(f"Error transforming image: {str(e)}")
            raise
