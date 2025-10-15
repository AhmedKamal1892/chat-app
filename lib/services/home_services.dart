import 'package:chat_app/models/user.dart';
import 'package:chat_app/services/auth_services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeServices {
  static final db = FirebaseFirestore.instance;
  static Stream<List<ChatUser>> getUsers() {
    final userStream = db
        .collection('users')
        .where('iud', isNotEqualTo: AuthServices.getCurrentUserId())
        .snapshots();
    final users = userStream.map((collectionSnapshot) {
      final usersDocs = collectionSnapshot.docs;
      final allUsersData = usersDocs.map((docSnapshot) {
        final userData = docSnapshot.data();
        return ChatUser.fromMap(userData);
      });
      return allUsersData.toList();
    });
    return users;
  }
}
