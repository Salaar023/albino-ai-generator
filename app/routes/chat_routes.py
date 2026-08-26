from flask import Blueprint, request, jsonify
from models.ai_assistant import AlbinoAssistant
from datetime import datetime

chat_bp = Blueprint('chat', __name__)
assistant = AlbinoAssistant()

@chat_bp.route('/message', methods=['POST'])
def send_message():
    """Send message to AI assistant."""
    try:
        data = request.get_json()
        message = data.get('message')
        
        if not message:
            return jsonify({'error': 'Message is required'}), 400
        
        # Get response from assistant
        response = assistant.chat(
            message=message,
            context=data.get('context', {})
        )
        
        return jsonify({
            'status': 'success',
            'response': response,
            'timestamp': datetime.now().isoformat()
        }), 200
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@chat_bp.route('/generate-with-ai', methods=['POST'])
def generate_with_ai():
    """Generate content using AI instructions."""
    try:
        data = request.get_json()
        content_type = data.get('type')  # 'image' or 'video'
        instruction = data.get('instruction')
        
        if not instruction or not content_type:
            return jsonify({'error': 'Type and instruction are required'}), 400
        
        # Generate content based on AI instructions
        result = assistant.generate_content(
            content_type=content_type,
            instruction=instruction
        )
        
        return jsonify({
            'status': 'success',
            'result': result,
            'timestamp': datetime.now().isoformat()
        }), 200
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500

@chat_bp.route('/history', methods=['GET'])
def get_history():
    """Get chat history."""
    try:
        history = assistant.get_history()
        return jsonify({
            'status': 'success',
            'history': history
        }), 200
    
    except Exception as e:
        return jsonify({'error': str(e)}), 500
