import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  String id;
  String content;
  Timestamp sendingTime;
  String senderId;
  String receiverId;
  Message({
    required this.id,
    required this.content,
    required this.sendingTime,
    required this.senderId,
    required this.receiverId,
  });

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
    result.addAll({'id': id});
    result.addAll({'content': content});
    result.addAll({'sendingTime': sendingTime});
    result.addAll({'senderId': senderId});
    result.addAll({'receiverId': receiverId});

    return result;
  }

  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      id: map['id'] ?? '',
      content: map['content'] ?? '',
      sendingTime: map['sendingTime'] is Timestamp
          ? map['sendingTime']
          : Timestamp.now(),
      senderId: map['senderId'] ?? '',
      receiverId: map['receiverId'] ?? '',
    );
  }
}
