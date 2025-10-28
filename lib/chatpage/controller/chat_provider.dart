import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ChatProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<Map<String, dynamic>> _chatList = [];
  List<Map<String, dynamic>> get chatList => _chatList;

  String _searchQuery = "";
  String get searchQuery => _searchQuery;

  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }

  // fetch chats + last message
  Future<void> fetchChats() async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) return;

    final usersSnapshot = await _firestore
        .collection("users")
        .where("uid", isNotEqualTo: currentUser.uid)
        .get();

    List<Map<String, dynamic>> chats = [];

    for (var userDoc in usersSnapshot.docs) {
      final user = userDoc.data();
      final chatId = ([currentUser.uid, userDoc.id]..sort()).join("_");

      final lastMessageSnapshot = await _firestore
          .collection("chats")
          .doc(chatId)
          .collection("messages")
          .orderBy("timeStamp", descending: true)
          .limit(1)
          .get();

      Map<String, dynamic>? lastMessage;
      if (lastMessageSnapshot.docs.isNotEmpty) {
        lastMessage = lastMessageSnapshot.docs.first.data();
      }

      chats.add({
        "userId": userDoc.id,
        "name": user["name"],
        "lastMessage": lastMessage?["text"] ?? "",
        "lastMessageTime": lastMessage?["timeStamp"] ?? null,
      });
    }

    // sort by lastMessageTime
    chats.sort((a, b) {
      final timeA = a["lastMessageTime"] as Timestamp?;
      final timeB = b["lastMessageTime"] as Timestamp?;
      if (timeA == null && timeB == null) return 0;
      if (timeA == null) return 1;
      if (timeB == null) return -1;
      return timeB.compareTo(timeA);
    });

    _chatList = chats;
    notifyListeners();
  }

  List<Map<String, dynamic>> get filteredChats {
    if (_searchQuery.isEmpty) return _chatList;
    return _chatList
        .where((chat) => (chat["name"] as String)
            .toLowerCase()
            .contains(_searchQuery))
        .toList();      
  }
} 
