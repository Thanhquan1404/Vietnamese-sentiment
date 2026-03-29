import React from 'react';
import { View, Text, StyleSheet } from 'react-native';

const config = {
  positive: { label: '😊 Tích cực', color: '#4CAF50', bg: '#E8F5E9' },
  negative: { label: '😠 Tiêu cực', color: '#F44336', bg: '#FFEBEE' },
  neutral: { label: '😐 Trung tính', color: '#FF9800', bg: '#FFF3E0' },
  error: { label: '⚠️ Lỗi', color: '#9E9E9E', bg: '#F5F5F5' },
};

export default function SentimentBadge({ sentiment }) {
  const style = config[sentiment] || config.error;
  return (
    <View style={[styles.badge, { backgroundColor: style.bg }]}>
      <Text style={[styles.text, { color: style.color }]}>{style.label}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  badge: { paddingHorizontal: 12, paddingVertical: 6, borderRadius: 40, alignSelf: 'flex-start' },
  text: { fontWeight: 'bold', fontSize: 14 },
});