import 'package:chat_app/models/user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  static final db = FirebaseFirestore.instance;
  static Future<void> addUserToUsersCollection(ChatUser user) async {
    final userDoc = db.collection('users').doc(user.iud);
    await userDoc.set(user.toMap());
  }

  static String? getCurrentUserId() {
    return FirebaseAuth.instance.currentUser?.uid;
  }

  static Future<void> getSignOut() async {
    await FirebaseAuth.instance.signOut();
  }
}
