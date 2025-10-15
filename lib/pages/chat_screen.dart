import 'package:chat_app/models/message.dart';
import 'package:chat_app/models/user.dart';
import 'package:chat_app/services/auth_services.dart';
import 'package:chat_app/services/chat_services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  final ChatUser selectedUser;
  const ChatScreen({super.key, required this.selectedUser});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController messageController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: (widget.selectedUser.photoUrl.isNotEmpty)
            ? Padding(
                padding: const EdgeInsets.only(left: 10),
                child: CircleAvatar(
                  radius: 1,
                  backgroundImage: NetworkImage(widget.selectedUser.photoUrl),
                ),
              )
            : Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Icon(Icons.person),
              ),
        title: Text(
          widget.selectedUser.name,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back))
        ],
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/chat_backround.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            children: [
              Expanded(
                child: StreamBuilder(
                  stream: ChatServices.getMessages(
                      AuthServices.getCurrentUserId()!,
                      widget.selectedUser.iud),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return Text('');
                    }
                    final messages = snapshot.data;
                    messages!
                        .sort((a, b) => a.sendingTime.compareTo(b.sendingTime));
                    final sortedMessages = snapshot.data;
                    return ListView.builder(
                        itemCount: sortedMessages!.length,
                        itemBuilder: (context, index) {
                          final message = sortedMessages[index];
                          return Align(
                            alignment: (message.senderId !=
                                    AuthServices.getCurrentUserId())
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            child: Container(
                              margin: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: (message.senderId !=
                                          AuthServices.getCurrentUserId())
                                      ? Colors.grey
                                      : Colors.deepPurpleAccent,
                                  borderRadius: (message.senderId !=
                                          AuthServices.getCurrentUserId())
                                      ? BorderRadius.only(
                                          topRight: Radius.circular(5),
                                          bottomLeft: Radius.circular(5),
                                          bottomRight: Radius.circular(5))
                                      : BorderRadius.only(
                                          topLeft: Radius.circular(5),
                                          bottomLeft: Radius.circular(5),
                                          bottomRight: Radius.circular(5))),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      message.content,
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: (message.senderId !=
                                                  AuthServices
                                                      .getCurrentUserId())
                                              ? Colors.black
                                              : Colors.white),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 5.0),
                                    child: Text(
                                      '${message.sendingTime.toDate().hour}:${message.sendingTime.toDate().minute}',
                                      textAlign: TextAlign.end,
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 9,
                                          color: (message.senderId !=
                                                  AuthServices
                                                      .getCurrentUserId())
                                              ? Colors.black
                                              : Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        });
                  },
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: messageController,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'please enter a message';
                          return null;
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          hintText: 'Message',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.white)),
                        ),
                      ),
                    ),
                    IconButton(
                        onPressed: onFieldSubmitted,
                        icon: Icon(Icons.send_rounded))
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> onFieldSubmitted() async {
    final value = messageController.text;
    final isMessageValid = formKey.currentState!.validate();
    if (isMessageValid) {
      final message = Message(
          id: '',
          content: value,
          sendingTime: Timestamp.now(),
          senderId: AuthServices.getCurrentUserId() ?? '',
          receiverId: widget.selectedUser.iud);
      await ChatServices.addMessage(message);
      messageController.clear();
    }
    return;
  }
}
