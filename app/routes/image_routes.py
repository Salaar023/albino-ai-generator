from flask import Blueprint, request, jsonify
from models.image_generator import ImageGenerator
import os
from datetime import datetime

image_bp = Blueprint('image', __name__)
generator = ImageGenerator()

@image_bp.route('/generate', methods=['POST'])
def generate_image():
    """Generate image from text prompt."""
    try:
        data = request.get_json()
        prompt = data.get('prompt')
        
        if not prompt:
            return jsonify({'error': 'Prompt is required'}), 400
        
        # Generate image
        image_path = generator.generate(
            prompt=prompt,
            num_inference_steps=data.get('steps', 50),
            guidance_scale=data.get('guidance_scale', 7.5)
        )
        
        return jsonify({
            'status': 'success',
            'image_path': image_path,
            'timestamp': datetime.now().isoformat()
        }), 200
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@image_bp.route('/transform', methods=['POST'])
def transform_image():
    """Transform existing image."""
    try:
        if 'image' not in request.files:
            return jsonify({'error': 'Image file is required'}), 400
        
        image_file = request.files['image']
        prompt = request.form.get('prompt')
        
        if not prompt:
            return jsonify({'error': 'Prompt is required'}), 400
        
        # Transform image
        output_path = generator.transform(
            image=image_file,
            prompt=prompt,
            strength=float(request.form.get('strength', 0.75))
        )
        
        return jsonify({
            'status': 'success',
            'image_path': output_path,
            'timestamp': datetime.now().isoformat()
        }), 200
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@image_bp.route('/<image_id>', methods=['GET'])
def get_image(image_id):
    """Retrieve generated image."""
    try:
        image_path = os.path.join('static/outputs', f'{image_id}.png')
        
        if not os.path.exists(image_path):
            return jsonify({'error': 'Image not found'}), 404
        
        return jsonify({
            'status': 'success',
            'image_path': image_path
        }), 200
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500
