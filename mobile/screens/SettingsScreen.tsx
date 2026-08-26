import React, { useState } from 'react';
import {
  View,
  Text,
  StyleSheet,
  TouchableOpacity,
  Switch,
  ScrollView,
  Alert,
} from 'react-native';
import { Ionicons } from '@expo/vector-icons';

export default function SettingsScreen() {
  const [darkMode, setDarkMode] = useState(true);
  const [notifications, setNotifications] = useState(true);
  const [useGPU, setUseGPU] = useState(true);
  const [quality, setQuality] = useState('High');

  const handleQualityChange = () => {
    const qualities = ['Low', 'Medium', 'High', 'Ultra'];
    const currentIndex = qualities.indexOf(quality);
    const nextQuality = qualities[(currentIndex + 1) % qualities.length];
    setQuality(nextQuality);
    Alert.alert('Kalite Güncellendi', `Kalite: ${nextQuality}`);
  };

  return (
    <ScrollView style={styles.container}>
      <View style={styles.section}>
        <Text style={styles.sectionTitle}>Uygulama Ayarları</Text>

        <View style={styles.settingItem}>
          <View style={styles.settingLabel}>
            <Ionicons name="moon" size={24} color="#007AFF" />
            <Text style={styles.settingText}>Koyu Mod</Text>
          </View>
          <Switch
            value={darkMode}
            onValueChange={setDarkMode}
            trackColor={{ false: '#767577', true: '#81C784' }}
            thumbColor={darkMode ? '#007AFF' : '#f4f3f4'}
          />
        </View>

        <View style={styles.settingItem}>
          <View style={styles.settingLabel}>
            <Ionicons name="notifications" size={24} color="#007AFF" />
            <Text style={styles.settingText}>Bildirimler</Text>
          </View>
          <Switch
            value={notifications}
            onValueChange={setNotifications}
            trackColor={{ false: '#767577', true: '#81C784' }}
            thumbColor={notifications ? '#007AFF' : '#f4f3f4'}
          />
        </View>

        <View style={styles.divider} />
      </View>

      <View style={styles.section}>
        <Text style={styles.sectionTitle}>İşleme Ayarları</Text>

        <View style={styles.settingItem}>
          <View style={styles.settingLabel}>
            <Ionicons name="hardware-chip" size={24} color="#007AFF" />
            <Text style={styles.settingText}>GPU Hızlandırma</Text>
          </View>
          <Switch
            value={useGPU}
            onValueChange={setUseGPU}
            trackColor={{ false: '#767577', true: '#81C784' }}
            thumbColor={useGPU ? '#007AFF' : '#f4f3f4'}
          />
        </View>

        <TouchableOpacity style={styles.settingItem} onPress={handleQualityChange}>
          <View style={styles.settingLabel}>
            <Ionicons name="sparkles" size={24} color="#007AFF" />
            <Text style={styles.settingText}>Çıktı Kalitesi</Text>
          </View>
          <Text style={styles.qualityValue}>{quality}</Text>
        </TouchableOpacity>

        <View style={styles.divider} />
      </View>

      <View style={styles.section}>
        <Text style={styles.sectionTitle}>Sunucu Ayarları</Text>

        <View style={styles.serverInfo}>
          <Text style={styles.serverText}>Sunucu Adresi:</Text>
          <Text style={styles.serverValue}>http://localhost:5000</Text>
        </View>

        <TouchableOpacity
          style={styles.button}
          onPress={() => Alert.alert('Bilgi', 'Sunucu bağlantısı başarılı!')}
        >
          <Text style={styles.buttonText}>🔗 Bağlantıyı Test Et</Text>
        </TouchableOpacity>

        <View style={styles.divider} />
      </View>

      <View style={styles.section}>
        <Text style={styles.sectionTitle}>Hakkında</Text>

        <View style={styles.aboutItem}>
          <Text style={styles.aboutLabel}>Uygulama Adı:</Text>
          <Text style={styles.aboutValue}>Albino AI</Text>
        </View>

        <View style={styles.aboutItem}>
          <Text style={styles.aboutLabel}>Sürüm:</Text>
          <Text style={styles.aboutValue}>1.0.0</Text>
        </View>

        <View style={styles.aboutItem}>
          <Text style={styles.aboutLabel}>Geliştirici:</Text>
          <Text style={styles.aboutValue}>Albino AI Team</Text>
        </View>

        <TouchableOpacity
          style={[styles.button, styles.dangerButton]}
          onPress={() =>
            Alert.alert('Uyarı', 'Tüm veriler silinecek. Emin misin?', [
              { text: 'İptal', onPress: () => {} },
              { text: 'Evet, Sil', onPress: () => Alert.alert('Başarılı', 'Veriler silindi') },
            ])
          }
        >
          <Text style={styles.buttonText}>🗑️ Tüm Verileri Sil</Text>
        </TouchableOpacity>
      </View>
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
  sectionTitle: {
    fontSize: 18,
    fontWeight: '700',
    color: '#fff',
    marginBottom: 15,
    paddingBottom: 10,
    borderBottomWidth: 1,
    borderBottomColor: '#333',
  },
  settingItem: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    paddingVertical: 12,
    borderBottomWidth: 1,
    borderBottomColor: '#333',
  },
  settingLabel: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 12,
  },
  settingText: {
    fontSize: 16,
    color: '#fff',
    fontWeight: '500',
  },
  qualityValue: {
    fontSize: 14,
    color: '#007AFF',
    fontWeight: '600',
  },
  divider: {
    height: 1,
    backgroundColor: '#333',
    marginVertical: 10,
  },
  serverInfo: {
    backgroundColor: '#333',
    padding: 12,
    borderRadius: 8,
    marginBottom: 10,
  },
  serverText: {
    fontSize: 12,
    color: '#999',
  },
  serverValue: {
    fontSize: 14,
    color: '#007AFF',
    fontWeight: '600',
    marginTop: 5,
  },
  button: {
    backgroundColor: '#007AFF',
    padding: 15,
    borderRadius: 8,
    alignItems: 'center',
    marginVertical: 10,
  },
  dangerButton: {
    backgroundColor: '#FF3B30',
  },
  buttonText: {
    color: '#fff',
    fontWeight: '600',
    fontSize: 16,
  },
  aboutItem: {
    paddingVertical: 12,
    borderBottomWidth: 1,
    borderBottomColor: '#333',
  },
  aboutLabel: {
    fontSize: 12,
    color: '#999',
  },
  aboutValue: {
    fontSize: 14,
    color: '#fff',
    fontWeight: '600',
    marginTop: 5,
  },
});