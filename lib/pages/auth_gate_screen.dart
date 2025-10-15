import 'package:chat_app/models/user.dart';
import 'package:chat_app/pages/home.dart';
import 'package:chat_app/services/auth_services.dart';
import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:firebase_ui_oauth_google/firebase_ui_oauth_google.dart';
import 'package:flutter/material.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.hasData) return HomeScreen();
          return SignInScreen(
            providers: [
              EmailAuthProvider(),
              GoogleProvider(
                  clientId:
                      '973446144639-ftsjh7m0qruu1omtq7fapmi1ra75pqk4.apps.googleusercontent.com')
            ],
            actions: [
              AuthStateChangeAction<UserCreated>((context, state) async {
                final userCurrent = FirebaseAuth.instance.currentUser;
                if (userCurrent != null) {
                  final chatUser = ChatUser(
                      iud: userCurrent.uid,
                      email: userCurrent.email!,
                      name: userCurrent.displayName ??
                          userCurrent.email!.split('@')[0],
                      photoUrl: userCurrent.photoURL ?? '');
                  await AuthServices.addUserToUsersCollection(chatUser);
                }
              })
            ],
            headerBuilder: (context, constraints, shrinkOffset) => SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'WeChat ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  ),
                  Icon(
                    Icons.chat,
                    size: 35,
                    color: Colors.deepPurpleAccent,
                  )
                ],
              ),
            ),
            subtitleBuilder: (context, action) {
              return (action == AuthAction.signIn)
                  ? Text('Please enter your account')
                  : Text('Create a new account');
            },
            footerBuilder: (context, action) => Text(
              'By signing in, you agree to our terms and conditions.',
              style: TextStyle(color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
}
