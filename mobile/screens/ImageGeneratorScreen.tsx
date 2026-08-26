import React, { useState } from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  TextInput,
  Image,
  ScrollView,
  Alert,
  ActivityIndicator,
} from 'react-native';
import * as ImagePicker from 'expo-image-picker';
import axios from 'axios';
import Spinner from 'react-native-loading-spinner-overlay';

const API_URL = 'http://localhost:5000/api/image';

export default function ImageGeneratorScreen() {
  const [prompt, setPrompt] = useState('');
  const [selectedImage, setSelectedImage] = useState<string | null>(null);
  const [generatedImage, setGeneratedImage] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [mode, setMode] = useState<'generate' | 'transform'>('generate');

  const pickImage = async () => {
    let result = await ImagePicker.launchImageLibraryAsync({
      mediaTypes: ImagePicker.MediaTypeOptions.Images,
      allowsEditing: true,
      aspect: [4, 3],
      quality: 1,
    });

    if (!result.canceled) {
      setSelectedImage(result.assets[0].uri);
      setMode('transform');
    }
  };

  const generateImage = async () => {
    if (!prompt.trim()) {
      Alert.alert('Hata', 'Lütfen bir açıklama yazın');
      return;
    }

    setLoading(true);
    try {
      const response = await axios.post(`${API_URL}/generate`, {
        prompt: prompt,
        steps: 50,
        guidance_scale: 7.5,
      });

      setGeneratedImage(response.data.image_path);
      Alert.alert('Başarılı', 'Resim oluşturuldu!');
    } catch (error: any) {
      Alert.alert('Hata', error.response?.data?.error || 'Resim oluşturulurken hata oluştu');
    } finally {
      setLoading(false);
    }
  };

  const transformImage = async () => {
    if (!prompt.trim() || !selectedImage) {
      Alert.alert('Hata', 'Lütfen resim seçin ve açıklama yazın');
      return;
    }

    setLoading(true);
    try {
      const formData = new FormData();
      formData.append('prompt', prompt);
      formData.append('strength', '0.75');

      const response = await axios.post(`${API_URL}/transform`, formData, {
        headers: {
          'Content-Type': 'multipart/form-data',
        },
      });

      setGeneratedImage(response.data.image_path);
      Alert.alert('Başarılı', 'Resim dönüştürüldü!');
    } catch (error: any) {
      Alert.alert('Hata', error.response?.data?.error || 'Resim dönüştürülürken hata oluştu');
    } finally {
      setLoading(false);
    }
  };

  return (
    <ScrollView style={styles.container}>
      <Spinner visible={loading} textContent="İşleniyor..." />

      <View style={styles.section}>
        <Text style={styles.label}>Mod Seç:</Text>
        <View style={styles.modeButtons}>
          <TouchableOpacity
            style={[styles.modeButton, mode === 'generate' && styles.activeModeButton]}
            onPress={() => {
              setMode('generate');
              setSelectedImage(null);
            }}
          >
            <Text style={styles.modeButtonText}>Oluştur</Text>
          </TouchableOpacity>
          <TouchableOpacity
            style={[styles.modeButton, mode === 'transform' && styles.activeModeButton]}
            onPress={() => setMode('transform')}
          >
            <Text style={styles.modeButtonText}>Dönüştür</Text>
          </TouchableOpacity>
        </View>
      </View>

      {mode === 'transform' && (
        <View style={styles.section}>
          <TouchableOpacity style={styles.imagePicker} onPress={pickImage}>
            {selectedImage ? (
              <Image source={{ uri: selectedImage }} style={styles.previewImage} />
            ) : (
              <Text style={styles.imagePickerText}>📷 Resim Seç</Text>
            )}
          </TouchableOpacity>
        </View>
      )}

      <View style={styles.section}>
        <Text style={styles.label}>Açıklama Yazın:</Text>
        <TextInput
          style={styles.input}
          placeholder="Örn: Güzel bir gün batımı..."
          placeholderTextColor="#999"
          value={prompt}
          onChangeText={setPrompt}
          multiline
          numberOfLines={4}
        />
      </View>

      <TouchableOpacity
        style={styles.button}
        onPress={mode === 'generate' ? generateImage : transformImage}
        disabled={loading}
      >
        <Text style={styles.buttonText}>
          {mode === 'generate' ? '✨ Resim Oluştur' : '🎨 Resmi Dönüştür'}
        </Text>
      </TouchableOpacity>

      {generatedImage && (
        <View style={styles.section}>
          <Text style={styles.label}>Oluşturulan Resim:</Text>
          <Image source={{ uri: generatedImage }} style={styles.generatedImage} />
          <TouchableOpacity
            style={[styles.button, styles.downloadButton]}
            onPress={() => Alert.alert('Bilgi', 'Resim indirildi!')}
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
  modeButtons: {
    flexDirection: 'row',
    gap: 10,
  },
  modeButton: {
    flex: 1,
    padding: 12,
    borderRadius: 8,
    backgroundColor: '#333',
    alignItems: 'center',
  },
  activeModeButton: {
    backgroundColor: '#007AFF',
  },
  modeButtonText: {
    color: '#fff',
    fontWeight: '600',
  },
  imagePicker: {
    width: '100%',
    height: 200,
    borderRadius: 12,
    backgroundColor: '#333',
    justifyContent: 'center',
    alignItems: 'center',
    borderWidth: 2,
    borderColor: '#007AFF',
    borderStyle: 'dashed',
  },
  imagePickerText: {
    fontSize: 24,
    color: '#007AFF',
  },
  previewImage: {
    width: '100%',
    height: '100%',
    borderRadius: 10,
  },
  input: {
    backgroundColor: '#333',
    color: '#fff',
    padding: 15,
    borderRadius: 8,
    textAlignVertical: 'top',
    fontSize: 14,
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
  generatedImage: {
    width: '100%',
    height: 300,
    borderRadius: 12,
    marginBottom: 10,
  },
});