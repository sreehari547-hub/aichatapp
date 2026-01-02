import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/chat_message_model.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get chat messages stream for a user
  Stream<List<ChatMessage>> getChatMessages(String userId) {
    return _firestore
        .collection('chats')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snapshot) {
      List<ChatMessage> messages = snapshot.docs
          .map((doc) => ChatMessage.fromMap(doc.id, doc.data()))
          .toList();
      // Sort by timestamp as backup
      messages.sort((a, b) => a.timestamp.compareTo(b.timestamp));
      return messages;
    });
  }

  // Save a chat message
  Future<void> saveMessage(ChatMessage message) async {
    await _firestore.collection('chats').add(message.toMap());
  }

  // Clear chat history for a user
  Future<void> clearChatHistory(String userId) async {
    final batch = _firestore.batch();
    final querySnapshot = await _firestore
        .collection('chats')
        .where('userId', isEqualTo: userId)
        .get();

    for (var doc in querySnapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }
}

