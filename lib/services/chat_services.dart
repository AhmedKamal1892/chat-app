import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:chat_app/models/message.dart';

class ChatServices {
  static final db = FirebaseFirestore.instance;
  static Stream<List<Message>> getMessages(
      String currentUserId, String receiverId) {
    final messageStream = db.collection('messages').where('senderId', whereIn: [
      currentUserId,
      receiverId
    ]).where('receiverId', whereIn: [currentUserId, receiverId]).snapshots();
    final messages = messageStream.map((collectionSnapshot) {
      final messagesDocs = collectionSnapshot.docs;
      final messagesList = messagesDocs.map((documentSnapshot) {
        final messageData = documentSnapshot.data();
        return Message.fromMap(messageData);
      });
      return messagesList.toList();
    });
    return messages;
  }

  static Future<void> addMessage(Message message) async {
    final messageDoc = db.collection('messages').doc();
    message.id = messageDoc.id;
    await messageDoc.set(message.toMap());
  }
}
