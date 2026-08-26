import React from 'react';
import { NavigationContainer } from '@react-navigation/native';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { createStackNavigator } from '@react-navigation/stack';
import { Ionicons } from '@expo/vector-icons';

import ImageGeneratorScreen from './screens/ImageGeneratorScreen';
import VideoGeneratorScreen from './screens/VideoGeneratorScreen';
import ChatAssistantScreen from './screens/ChatAssistantScreen';
import SettingsScreen from './screens/SettingsScreen';

const Tab = createBottomTabNavigator();
const Stack = createStackNavigator();

export default function App() {
  return (
    <NavigationContainer>
      <Tab.Navigator
        screenOptions={({ route }) => ({
          tabBarIcon: ({ focused, color, size }) => {
            let iconName: any;

            if (route.name === 'ImageGen') {
              iconName = focused ? 'images' : 'images-outline';
            } else if (route.name === 'VideoGen') {
              iconName = focused ? 'play-circle' : 'play-circle-outline';
            } else if (route.name === 'Chat') {
              iconName = focused ? 'chatbubbles' : 'chatbubbles-outline';
            } else if (route.name === 'Settings') {
              iconName = focused ? 'settings' : 'settings-outline';
            }

            return <Ionicons name={iconName} size={size} color={color} />;
          },
          tabBarActiveTintColor: '#007AFF',
          tabBarInactiveTintColor: '#999',
          headerShown: true,
        })}
      >
        <Tab.Screen
          name="ImageGen"
          component={ImageGeneratorScreen}
          options={{
            title: 'Resim Oluştur',
            headerTitleAlign: 'center',
          }}
        />
        <Tab.Screen
          name="VideoGen"
          component={VideoGeneratorScreen}
          options={{
            title: 'Video Oluştur',
            headerTitleAlign: 'center',
          }}
        />
        <Tab.Screen
          name="Chat"
          component={ChatAssistantScreen}
          options={{
            title: 'AI Asistan',
            headerTitleAlign: 'center',
          }}
        />
        <Tab.Screen
          name="Settings"
          component={SettingsScreen}
          options={{
            title: 'Ayarlar',
            headerTitleAlign: 'center',
          }}
        />
      </Tab.Navigator>
    </NavigationContainer>
  );
}