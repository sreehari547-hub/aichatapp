import 'package:cloud_firestore/cloud_firestore.dart';

class ChatMessage {
  final String id;
  final String userId;
  final String message;
  final String sender; 
  final DateTime timestamp;

  ChatMessage({
    required this.id,
    required this.userId,
    required this.message,
    required this.sender,
    required this.timestamp,
  });

  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'message': message,
      'sender': sender,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }

  // Create from Firestore document
  factory ChatMessage.fromMap(String id, Map<String, dynamic> map) {
    DateTime timestamp;
    final timestampValue = map['timestamp'];
    if (timestampValue != null) {
      if (timestampValue is Timestamp) {
        timestamp = timestampValue.toDate();
      } else if (timestampValue is DateTime) {
        timestamp = timestampValue;
      } else if (timestampValue is String) {
        timestamp = DateTime.parse(timestampValue);
      } else {
        timestamp = DateTime.now();
      }
    } else {
      timestamp = DateTime.now();
    }

    return ChatMessage(
      id: id,
      userId: map['userId'] ?? '',
      message: map['message'] ?? '',
      sender: map['sender'] ?? '',
      timestamp: timestamp,
    );
  }
}

