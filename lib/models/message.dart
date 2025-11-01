

import 'package:cloud_firestore/cloud_firestore.dart';

class Message {
  final String senderid;
  final String sendermail;
  final String sendername; 
  final String receiverid;
  final String message;
  final Timestamp timestamp;

  Message({
    required this.sendername,
    required this.senderid,
    required this.sendermail,
    required this.receiverid,
    required this.message,
    required this.timestamp,
  });
  // convert to map

  Map<String, dynamic> toMap() {
    return {
      'senderid': senderid,
      'sendername':sendername,
      'sendermail': sendermail,
      'receiverid': receiverid,
      'message': message,
      'timestamp': timestamp,
    };
  }
}
