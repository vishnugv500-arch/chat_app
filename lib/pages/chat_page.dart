
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:jichat/components/chat_bubble.dart';
import 'package:jichat/components/textField.dart';
// ignore: unused_import
import 'package:jichat/models/message.dart';
import 'package:jichat/services/auth/auth_service.dart';
import 'package:jichat/services/chat/chat_service.dart';

// ignore: must_be_immutable
class ChatPage extends StatefulWidget {
  final String receivername;
  final String receiverid;
  const ChatPage({
    super.key,
    required this.receiverid,
     required this.receivername,
  });

  @override
  State<StatefulWidget> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _message = TextEditingController();

  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();

  FocusNode myfocusNode = FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    myfocusNode.addListener(() {
      if (myfocusNode.hasFocus) {
        Future.delayed(const Duration(microseconds: 500), () => scrolldown());
      }
    });
    Future.delayed(const Duration(microseconds: 500), () =>scrolldown());
  }

  @override
  void dispose() {
    // TODO: implement dispose
    myfocusNode.dispose();
    _message.dispose();
    super.dispose();
  }

  final ScrollController _scrollController = ScrollController();

  void scrolldown() {
      if (_scrollController.hasClients){
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(seconds: 1),
      curve: Curves.fastOutSlowIn,
    );
  }}

  void sendMessage() async {
    if (_message.text.isNotEmpty) {
      await _chatService.sendMessage(widget.receiverid, _message.text);
      _message.clear();
    }
    scrolldown();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        // iconTheme: IconThemeData(color: Theme.of(context).colorScheme.surface),
        title: Text(
          widget.receivername,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey,
      ),
      body: Column(
        // display all msg
        children: [
          Expanded(child: buildmessagelist()),
          // user input msg
          builduserinput(),
        ],
      ),
    );
  }

  Widget buildmessagelist() {
    String senderid = _authService.currentuser()!.uid;
    return StreamBuilder(
      stream: _chatService.getmessage(widget.receiverid, senderid),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return (Text(
            "ERROR",
            style: TextStyle(
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          ));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text(
            "loading",
            style: TextStyle(
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          );
        }

        return ListView(
          controller: _scrollController,
          children: snapshot.data!.docs
              .map((doc) => buildmessageitem(doc))
              .toList(),
        );
      },
    );
  }

  Widget buildmessageitem(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    bool currentUser = data['senderid'] == _authService.currentuser()!.uid;

    // var alignment = currentUser ? Alignment.centerRight : Alignment.centerLeft;

    return Container(
      // alignment: alignment,
      child: Column(
        crossAxisAlignment: currentUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          ChatBubble(message: data["message"], currentUser: currentUser),
        ],
      ),
    );
  }

  Widget builduserinput() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10)
        ),
        child: Row(
          children: [
            Expanded(
              child: MytextField(
                contRoller: _message,
                teXt: "message",
                obse: false,
                focusNode: myfocusNode,
              ),
            ),
            Container(
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 60, 203, 216),
                shape: BoxShape.circle,
              ),
              margin: EdgeInsets.only(right: 10),
              child: IconButton(
                onPressed: sendMessage,
                icon: Icon(Icons.send, size: 35, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
