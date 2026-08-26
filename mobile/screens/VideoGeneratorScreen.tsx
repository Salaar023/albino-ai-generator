import React, { useState } from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  TextInput,
  ScrollView,
  Alert,
  Slider,
} from 'react-native';
import axios from 'axios';
import Spinner from 'react-native-loading-spinner-overlay';

const API_URL = 'http://localhost:5000/api/video';

export default function VideoGeneratorScreen() {
  const [prompt, setPrompt] = useState('');
  const [duration, setDuration] = useState(10);
  const [fps, setFps] = useState(24);
  const [loading, setLoading] = useState(false);
  const [videoPath, setVideoPath] = useState<string | null>(null);

  const generateVideo = async () => {
    if (!prompt.trim()) {
      Alert.alert('Hata', 'Lütfen bir açıklama yazın');
      return;
    }

    setLoading(true);
    try {
      const response = await axios.post(`${API_URL}/generate`, {
        prompt: prompt,
        duration: duration,
        fps: fps,
      });

      setVideoPath(response.data.video_path);
      Alert.alert('Başarılı', 'Video oluşturuldu!');
    } catch (error: any) {
      Alert.alert('Hata', error.response?.data?.error || 'Video oluşturulurken hata oluştu');
    } finally {
      setLoading(false);
    }
  };

  return (
    <ScrollView style={styles.container}>
      <Spinner visible={loading} textContent="Video oluşturuluyor..." />

      <View style={styles.section}>
        <Text style={styles.label}>Video Açıklaması:</Text>
        <TextInput
          style={styles.input}
          placeholder="Örn: Orman içinde koşan bir geyik..."
          placeholderTextColor="#999"
          value={prompt}
          onChangeText={setPrompt}
          multiline
          numberOfLines={4}
        />
      </View>

      <View style={styles.section}>
        <Text style={styles.label}>Süre (saniye): {duration}s</Text>
        <Slider
          style={styles.slider}
          minimumValue={5}
          maximumValue={30}
          step={1}
          value={duration}
          onValueChange={setDuration}
          minimumTrackTintColor="#007AFF"
          maximumTrackTintColor="#333"
        />
      </View>

      <View style={styles.section}>
        <Text style={styles.label}>FPS (Hız): {fps}</Text>
        <Slider
          style={styles.slider}
          minimumValue={24}
          maximumValue={60}
          step={1}
          value={fps}
          onValueChange={setFps}
          minimumTrackTintColor="#007AFF"
          maximumTrackTintColor="#333"
        />
      </View>

      <TouchableOpacity
        style={styles.button}
        onPress={generateVideo}
        disabled={loading}
      >
        <Text style={styles.buttonText}>🎬 Video Oluştur</Text>
      </TouchableOpacity>

      {videoPath && (
        <View style={styles.section}>
          <Text style={styles.label}>Video Oluşturuldu!</Text>
          <View style={styles.videoPreview}>
            <Text style={styles.videoText}>▶️ {videoPath}</Text>
          </View>
          <TouchableOpacity
            style={[styles.button, styles.downloadButton]}
            onPress={() => Alert.alert('Bilgi', 'Video indirildi!')}
          >
            <Text style={styles.buttonText}>💾 İndir</Text>
          </TouchableOpacity>
        </View>
      )}
    </ScrollView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#1a1a1a',
    padding: 15,
  },
  section: {
    marginBottom: 20,
  },
  label: {
    fontSize: 16,
    fontWeight: '600',
    color: '#fff',
    marginBottom: 10,
  },
  input: {
    backgroundColor: '#333',
    color: '#fff',
    padding: 15,
    borderRadius: 8,
    textAlignVertical: 'top',
    fontSize: 14,
  },
  slider: {
    width: '100%',
    height: 40,
  },
  button: {
    backgroundColor: '#007AFF',
    padding: 15,
    borderRadius: 8,
    alignItems: 'center',
    marginBottom: 10,
  },
  downloadButton: {
    backgroundColor: '#34C759',
  },
  buttonText: {
    color: '#fff',
    fontWeight: '600',
    fontSize: 16,
  },
  videoPreview: {
    backgroundColor: '#333',
    padding: 20,
    borderRadius: 12,
    alignItems: 'center',
  },
  videoText: {
    color: '#007AFF',
    fontSize: 14,
    fontWeight: '600',
  },
});