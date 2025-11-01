import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';
import 'package:jichat/components/user_tile.dart';
import 'package:jichat/pages/chat_page.dart';
import 'package:jichat/pages/search_page.dart';
// ignore: unused_import
import 'package:jichat/services/auth/auth_gate.dart';
// ignore: unused_import
import 'package:jichat/services/auth/auth_service.dart';
import 'package:jichat/components/drawer.dart';
import 'package:jichat/services/chat/chat_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required dataa});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final chatService = ChatService();

  final authService = AuthService();
  List<Map<String, dynamic>> dataa = [];
  final uid = FirebaseAuth.instance.currentUser?.uid;

  @override
  void initState() {
    super.initState();
    getcontact();
  }

  void getcontact() async {
    final contact = await FirebaseFirestore.instance
        .collection('User')
        .doc(uid)
        .collection('contactlist')
        .get();

    for (var doc in contact.docs) {
      print(doc.data());
      dataa.add(doc.data());
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.search),
        onPressed: () async {
          // open SearchPage and wait for selected user
          final result = await Get.to(() => const SearchPage());
          if (result != null && !dataa.any((u) => u['uid'] == result['uid'])) {
            setState(() {
          //    getcontact(); // add new user
            });
          }
        },
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        centerTitle: true,
        // actions: [
        //   IconButton(icon:Icon(Icons.search), onPressed: () {  },)
        // ],
        toolbarHeight: 70,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey,
        elevation: 0,

        title: Text("JICHAT", style: TextStyle(fontWeight: FontWeight.bold)),
      ),

      drawer: Mydrawer(),
      body: dataa.isEmpty
          ? userlist("search friends")
          : ListView.builder(
              itemCount: dataa.length,
              itemBuilder: (context, index) {
                final user = dataa[index];
                return singleUserView(user['uid']);
              },
            ),
    );
  }

  Widget userlist(String text) {
    // return StreamBuilder(
    //   stream: chatService.getUserStream(),
    //   builder: (context, snapshot) {
    //     if (snapshot.hasError) {
    //       return const Text("error");
    //     }
    //     if (snapshot.connectionState == ConnectionState.waiting) {
    //       return const Text("Loading..");
    //     }
    //     return ListView(

    //       children: snapshot.data!.map((userdata) {
    //         // print("value $userdata");
    //         return userviewlist(userdata, context);
    //       }).toList(),
    // );
    // },
    // );
    return Center(
      child: Text(
        text,
        style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),
      ),
    );
  }

  Widget singleUserView(String uid) {
    return StreamBuilder(
      stream: chatService.getUserStream(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(
            child: Text("Loading...", style: TextStyle(color: Colors.red)),
          );
        }
        final allUsers = snapshot.data!;
        final user = allUsers.firstWhere(
          (u) => u['uid'] == uid,
          orElse: () => <String, dynamic>{},
        );
        if (user.isEmpty) return Center(child: Text("User not found"));
        return userviewlist(user, context);
      },
    );
  }

  Widget userviewlist(Map<String, dynamic> userdata, BuildContext context) {
    return userdata['email'] != FirebaseAuth.instance.currentUser?.email
        ? Padding(
            padding: const EdgeInsets.all(8.0),
            child: Usertile(
              text: userdata['name'] ?? 'No username',
              ontap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatPage(
                      receivername: userdata["name"],
                      receiverid: userdata["uid"],
                    ),
                  ),
                );
              },
            ),
          )
        : SizedBox();
  }
}
