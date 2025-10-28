import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SinglechatProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final User currentUser = FirebaseAuth.instance.currentUser!;

  final String receiverId;
  final String chatId;

  final ScrollController scrollController = ScrollController();

  SinglechatProvider({required this.receiverId})
      : chatId = (() {
          final ids = [FirebaseAuth.instance.currentUser!.uid, receiverId];
          ids.sort();
          return ids.join("_"); // ✅ unique chatId
        })();

  /// ✅ Send a message
  Future<void> sendMessage(String message) async {
    if (message.trim().isEmpty) return;

    await _firestore.collection("chats").doc(chatId).collection("messages").add({
      "senderId": currentUser.uid,
      "receiverId": receiverId,
      "text": message.trim(),
      "timeStamp": FieldValue.serverTimestamp(),
    });

    scrollToBottom();
  }

  /// ✅ Stream messages
  Stream<QuerySnapshot<Map<String, dynamic>>> fetchMessages() {
    return _firestore
        .collection("chats")
        .doc(chatId)
        .collection("messages")
        .orderBy("timeStamp", descending: false)
        .snapshots();
  }

  /// ✅ Scroll down
  void scrollToBottom() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }
}
