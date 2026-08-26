from flask import Blueprint, request, jsonify
from models.video_generator import VideoGenerator
import os
from datetime import datetime

video_bp = Blueprint('video', __name__)
generator = VideoGenerator()

@video_bp.route('/generate', methods=['POST'])
def generate_video():
    """Generate video from text prompt."""
    try:
        data = request.get_json()
        prompt = data.get('prompt')
        
        if not prompt:
            return jsonify({'error': 'Prompt is required'}), 400
        
        # Generate video
        video_path = generator.generate(
            prompt=prompt,
            duration=data.get('duration', 10),
            fps=data.get('fps', 24)
        )
        
        return jsonify({
            'status': 'success',
            'video_path': video_path,
            'timestamp': datetime.now().isoformat()
        }), 200
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@video_bp.route('/enhance', methods=['POST'])
def enhance_video():
    """Enhance video quality."""
    try:
        if 'video' not in request.files:
            return jsonify({'error': 'Video file is required'}), 400
        
        video_file = request.files['video']
        
        # Enhance video
        output_path = generator.enhance(
            video=video_file,
            scale_factor=int(request.form.get('scale', 2))
        )
        
        return jsonify({
            'status': 'success',
            'video_path': output_path,
            'timestamp': datetime.now().isoformat()
        }), 200
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@video_bp.route('/<video_id>', methods=['GET'])
def get_video(video_id):
    """Retrieve generated video."""
    try:
        video_path = os.path.join('static/outputs', f'{video_id}.mp4')
        
        if not os.path.exists(video_path):
            return jsonify({'error': 'Video not found'}), 404
        
        return jsonify({
            'status': 'success',
            'video_path': video_path
        }), 200
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500
