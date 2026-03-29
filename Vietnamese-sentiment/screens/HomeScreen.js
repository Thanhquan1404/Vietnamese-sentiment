import React, { useState } from 'react';
import { View, StyleSheet, ScrollView } from 'react-native';
import { TextInput, Button, Card, Title, Paragraph, ActivityIndicator } from 'react-native-paper';
import { analyzeSentiment } from '../services/api';
import SentimentBadge from '../components/SentimentBadge';

export default function HomeScreen() {
  const [inputText, setInputText] = useState('');
  const [loading, setLoading] = useState(false);
  const [history, setHistory] = useState([]);

  const handleAnalyze = async () => {
    if (!inputText.trim()) return;
    setLoading(true);
    const result = await analyzeSentiment(inputText);
    setLoading(false);
    const newEntry = {
      id: Date.now(),
      text: inputText,
      sentiment: result.sentiment,
      confidence: result.confidence,
      timestamp: new Date().toLocaleTimeString(),
    };
    setHistory([newEntry, ...history]);
    setInputText('');
  };

  return (
    <ScrollView style={styles.container}>
      <Card style={styles.inputCard}>
        <Card.Content>
          <Title>📝 Nhập câu của bạn</Title>
          <TextInput
            mode="outlined"
            multiline
            numberOfLines={4}
            value={inputText}
            onChangeText={setInputText}
            placeholder="Ví dụ: Hôm nay tôi thật sự rất vui!"
            style={styles.input}
          />
          <Button
            mode="contained"
            onPress={handleAnalyze}
            loading={loading}
            disabled={loading}
            style={styles.button}
            buttonColor="#FF6B6B"
          >
            Phân tích cảm xúc
          </Button>
        </Card.Content>
      </Card>

      <Title style={styles.historyTitle}>📜 Lịch sử phiên</Title>
      {history.map((item) => (
        <Card key={item.id} style={styles.historyCard}>
          <Card.Content>
            <Paragraph style={styles.text}>{item.text}</Paragraph>
            <View style={styles.row}>
              <SentimentBadge sentiment={item.sentiment} />
              <Paragraph style={styles.time}>{item.timestamp}</Paragraph>
            </View>
            <Paragraph style={styles.confidence}>
              Độ tin cậy: {(item.confidence * 100).toFixed(1)}%
            </Paragraph>
          </Card.Content>
        </Card>
      ))}
    </ScrollView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, padding: 16, backgroundColor: '#FFF9F0' },
  inputCard: { marginBottom: 20, borderRadius: 24, backgroundColor: '#FFFFFF', elevation: 4 },
  input: { marginVertical: 12, backgroundColor: '#FFF' },
  button: { marginTop: 8, borderRadius: 30 },
  historyTitle: { fontSize: 22, marginVertical: 12, color: '#FF6B6B' },
  historyCard: { marginBottom: 12, borderRadius: 20, backgroundColor: '#FFFFFF' },
  text: { fontSize: 16, marginBottom: 8, color: '#333' },
  row: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', marginBottom: 4 },
  time: { fontSize: 12, color: '#999' },
  confidence: { fontSize: 12, color: '#666', marginTop: 4 },
});