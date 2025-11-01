

import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool currentUser;

  const ChatBubble({
    super.key,
    required this.message,
    required this.currentUser,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: currentUser ? Color.fromARGB(255, 60, 203, 216) : const Color.fromARGB(255, 210, 210, 210)
      ),padding: EdgeInsets.all(10),
      margin: EdgeInsets.symmetric(horizontal: 15,vertical: 8),
      child: Text(message,style: TextStyle(fontSize: 20),),
    );
  }
}
