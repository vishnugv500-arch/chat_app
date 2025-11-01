import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:jichat/models/message.dart';

class ChatService {
  // get instance for firestore & auth
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  User auth = FirebaseAuth.instance.currentUser!;

  // get user stream
  Stream<List<Map<String, dynamic>>> getUserStream() {
    return firestore.collection("User").snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final user = doc.data();
        return user;
      }).toList();
    });
  }

  // send message
  Future<void> sendMessage(String receiverid, message) async {
    // get currentuser
    final String currentUserid = auth.uid;
    final String currentUsermail = auth.email!;
    final String currentusername=auth.displayName??auth.email!;
    final Timestamp timestamp = Timestamp.now();

    //create a new message

    Message newmessage = Message(
      senderid: currentUserid,
      sendermail: currentUsermail,
      receiverid: receiverid,
      message: message,
      timestamp: timestamp, 
      sendername: currentusername,
    );

    // chatroom id for 2
    List<String> ids = [currentUserid, receiverid];
    ids.sort();
    String chatroomid = ids.join('_');

    // add msges to db
    await firestore
        .collection("chatroom")
        .doc(chatroomid)
        .collection("message")
        .add(newmessage.toMap());
  }

  // receive message

  Stream<QuerySnapshot> getmessage(String userId, otheruserid) {
    // construct chatroom
    List<String> ids = [userId, otheruserid];
    ids.sort();
    String chatroomid = ids.join('_');

    return firestore
        .collection("chatroom")
        .doc(chatroomid)
        .collection("message")
        .orderBy("timestamp", descending: false).snapshots();
  }
}
