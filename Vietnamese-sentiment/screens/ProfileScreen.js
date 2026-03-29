import { View, Text, StyleSheet } from 'react-native';
import { Avatar, Card } from 'react-native-paper';

export default function ProfileScreen() {
  return (
    <View style={styles.container}>
      <Card style={styles.card}>
        <Card.Content style={styles.content}>
          <Avatar.Icon size={80} icon="emoticon-happy" style={styles.avatar} />
          <Text style={styles.name}>Người dùng cảm xúc</Text>
          <Text style={styles.bio}>Phân tích cảm xúc tiếng Việt với PhoBERT</Text>
        </Card.Content>
      </Card>
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, justifyContent: 'center', alignItems: 'center', backgroundColor: '#FFF9F0' },
  card: { width: '80%', borderRadius: 32, elevation: 4 },
  content: { alignItems: 'center' },
  avatar: { backgroundColor: '#FF6B6B', marginBottom: 16 },
  name: { fontSize: 24, fontWeight: 'bold', color: '#333' },
  bio: { fontSize: 14, color: '#666', marginTop: 8, textAlign: 'center' },
});