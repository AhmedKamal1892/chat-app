import 'dart:math';

import 'package:chat_app/pages/chat_screen.dart';
import 'package:chat_app/services/auth_services.dart';
import 'package:chat_app/services/home_services.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //String searchUser = '';
  final TextEditingController searchUser = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'WeChat',
            style: TextStyle(
                color: Colors.deepPurple, fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
                onPressed: () => AuthServices.getSignOut(),
                icon: Icon(
                  Icons.logout_outlined,
                  weight: 5,
                ))
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                onChanged: (value) {
                  setState(() {});
                },
                onSubmitted: (value) => FocusScope.of(context).unfocus(),
                controller: searchUser,
                decoration: InputDecoration(
                  hintText: 'Search chat...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            Expanded(
              child: StreamBuilder(
                  stream: HomeServices.getUsers(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return CircularProgressIndicator();
                    final registeredUsers = snapshot.data!;
                    final filteredUsers = registeredUsers.where((user) {
                      final name = user.name;
                      return searchUser.text.isEmpty ||
                          name.contains(searchUser.text);
                    }).toList();
                    return ListView.separated(
                        itemBuilder: (context, index) {
                          final user = filteredUsers[index];
                          return ListTile(
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    selectedUser: user,
                                  ),
                                )),
                            leading: CircleAvatar(
                              backgroundImage: (user.photoUrl.isNotEmpty)
                                  ? NetworkImage(user.photoUrl, scale: sqrt1_2)
                                  : null,
                              child: (user.photoUrl.isEmpty)
                                  ? Icon(
                                      Icons.person,
                                      size: 20,
                                    )
                                  : null,
                            ),
                            title: Text(
                              user.name,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) =>
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 17),
                              child: const Divider(),
                            ),
                        itemCount: filteredUsers.length);
                  }),
            ),
          ],
        ));
  }
}
              // TextField(decoration: InputDecoration(hintText: 'Search for User...',prefixIcon: Icon(Icons.search,size: 30,),border:OutlineInputBorder(borderRadius:
              // BorderRadius.all(Radius.circular(12),)
              // ,)
              // ,),
              // onChanged: (value) {
              //   setState(() {
              //     searchValue=value.toLowerCase();
              //   });
              // },
              // )
              //,
